"""Build an inspectable SQLite sample. Python 3.10+, SQLite 3.37+."""
from pathlib import Path
from itertools import product
import argparse
import sqlite3

from inverse_rules import compile_word
from inverse_layers import affine, layer, step

QUESTIONS = [
("01_ancestors", "Which inputs arrive at 3 after exactly seven or nine steps?",
 "Complete inverse enumeration. Includes multiples of three. Edit the initial 3 to test other small targets.",
 """WITH RECURSIVE back(d,x) AS (
      VALUES(0,3)
      UNION ALL SELECT d+1,2*x FROM back WHERE d<9
      UNION ALL SELECT d+1,(2*x-1)/3 FROM back WHERE d<9 AND x%3=2)
    SELECT d,x FROM back WHERE d IN (7,9) ORDER BY d,x"""),
("02_membership", "Which sampled orbits contain 5, and at what positions?",
 "Observed prefixes only. Membership in an orbit is a relation, not a unique owner.",
 "SELECT start_n,position FROM visit WHERE n=5 ORDER BY start_n,position"),
("03_merge", "Where do 1462 and 1463 first merge at the same time?",
 "First synchronous meeting in two recorded prefixes.",
 """SELECT a.position,a.n FROM visit a JOIN visit b USING(position,n)
    WHERE a.start_n=1462 AND b.start_n=1463 ORDER BY a.position LIMIT 1"""),
("04_open", "Which observed starts still have no recorded repeat or visit to 1?",
 "A finite cutoff cannot prove divergence.",
 "SELECT * FROM orbit_summary WHERE observed='prefix only' ORDER BY start_n"),
("05_digits", "How does 19 read in bases 2 and 3, starting from the units digit?",
 "Exact positions. The zeros beyond the last recorded digit are implicit.",
 "SELECT base,place,value FROM digit WHERE n=19 AND base IN (2,3) ORDER BY base,place"),
("06_rule_identity", "Can two paths admit the same targets and differ on closure?",
 "DO and DOD share the same unit predicate. A return_target is a positive fixed input for the whole word.",
 """SELECT word,code,required_residue,required_modulus,forbidden_residue,forbidden_modulus,
           p,q,b,return_target FROM path_form JOIN rule_form USING(code)
    WHERE word IN ('DO','DOD') ORDER BY word"""),
("07_self_exclusion", "Which length-three paths force a nonzero rotation modulo 5?",
 "Here x=(p*y-b)/q. Equal slopes p and q modulo m and nonzero b rule out a fixed point.",
 "SELECT * FROM obstruction WHERE length(word)=3 AND m=5 ORDER BY word"),
("08_phase", "What happens to the exact fifth root of unity for 19 under DOD?",
 "The phase at n is exp(2*pi*i*(n mod m)/m). A phase shift of 1 mod 5 is a fifth of a turn.",
 """SELECT target,ancestor,exponent AS initial_exponent,ancestor%5 AS final_exponent,
           ((ancestor-target)%5+5)%5 AS shift
    FROM compatible JOIN phase ON n=target AND m=5 WHERE target=19 AND word='DOD'"""),
("09_shared_digit", "How many proper unit ancestors at depth 8 can 167 have?",
 "Complete depth-eight unit search with every earlier value strictly above 167.",
 """SELECT ancestor,word FROM compatible WHERE target=167 AND proper AND length(word)=8
    ORDER BY ancestor"""),
("10_triple", "Which first-odd groups can attain their maxima in pairs?",
 "Three witnesses. Exact maximality and incompatibility across all lifts come from the generator.",
 """SELECT target,name,count(*) AS score FROM compatible JOIN member USING(word)
    WHERE target IN (31,1219,1615) AND proper AND name LIKE 'd10_%'
    GROUP BY target,name ORDER BY target,name"""),
("11_primitive", "What is the shortest nonempty return to 1 in this path catalog?",
 "All D/O words through length ten. A longer return may repeat a shorter one.",
 """SELECT word,return_target FROM path_form WHERE return_target=1
    ORDER BY length(word),word LIMIT 1"""),
("12_missing", "Which sampled integers have no recorded incoming edge?",
 "Missing observations only. An actual integer always has its double as a predecessor.",
 """SELECT n FROM integer_state WHERE NOT EXISTS(SELECT 1 FROM step WHERE dst=n)
    ORDER BY n"""),
("13_shared_suffix", "Can a prefix be completed using edges seen from other starts?",
 "An observation ending early and a certified route to 1 can coexist.",
 """SELECT s.start_n,s.last_position,v.n AS last_state,s.first_one,k.distance
    FROM orbit_summary s JOIN visit v ON v.start_n=s.start_n AND v.position=s.last_position
    JOIN distance_to_one k ON k.n=s.start_n WHERE s.observed='prefix only' ORDER BY s.start_n"""),
("14_scope", "Which map, ranges and definitions does this example use?",
 "Read these limits before interpreting empty results.", "SELECT * FROM metadata ORDER BY key")
]


def code_of(rule):
    return ''.join(str(rule.address//3**i % 3) for i in range(rule.r+1))


def populate(db):
    db.executescript(Path(__file__).with_name("collatz_schema.sql").read_text())
    db.executemany('INSERT INTO metadata VALUES(?,?)', [
        ('map','Even x/2. Odd (3x+1)/2. Positive integers, shortened clock.'),
        ('orbit','Starts 1 through 200, plus 1219, 1462, 1463 and 1615. First repeat or 40 steps.'),
        ('path','Every word through length 10, including the empty prefix. D doubles. O takes (2y-1)/3.'),
        ('rule','Low ternary digits first. All but the last must match. Last must differ. Unit paths only.'),
        ('proper','All preceding states strictly above the target. The full return is tested separately.'),
        ('bounds','Demo limits paths to 18 steps and sample targets to 10^12 for exact SQLite arithmetic.'),
        ('scope','The question table stores reproducible SQL. No assumption of convergence.'),
    ])
    db.executemany('INSERT INTO radix VALUES(?)',[(2,),(3,),(5,),(7,)])
    db.executemany('INSERT INTO modulus VALUES(?)',[(5,),(7,),(11,),(13,)])
    for start in list(range(1,201))+[1219,1462,1463,1615]:
        db.execute('INSERT OR IGNORE INTO integer_state VALUES(?)',(start,))
        db.execute('INSERT INTO orbit VALUES(?)',(start,))
        x, prev, seen = start, None, set()
        for j in range(41):
            if j:
                db.execute('INSERT OR IGNORE INTO integer_state VALUES(?)',(x,))
                db.execute('INSERT OR IGNORE INTO step VALUES(?,?)',(prev,x))
            db.execute('INSERT INTO visit(start_n,position,n,previous_n) VALUES(?,?,?,?)',
                       (start,j,x,prev))
            if x in seen:
                break
            seen.add(x)
            prev,x=x,step(x)
    for y in [1,3,5,19,31,47,95,167,1219,1615]:
        db.execute('INSERT INTO target VALUES(?)',(y,))
    for d in range(11):
        for symbols in product('DO',repeat=d):
            word = ''.join(symbols)
            code = code_of(compile_word(word))
            db.execute('INSERT OR IGNORE INTO rule VALUES(?)',(code,))
            db.execute('INSERT INTO path(word,code) VALUES(?,?)',(word,code))
    for d in (8,10):
        for e in range(1,d+1):
            name = f'd{d}_first_O_{e}'
            db.execute('INSERT INTO family VALUES(?,?)',(name,f'Depth {d}, first O at step {e}'))
            db.execute('INSERT INTO member SELECT ?,word FROM path WHERE length(word)=? AND instr(word,\'O\')=?',
                       (name,d,e))
    db.executemany('INSERT INTO question VALUES(?,?,?,?)',QUESTIONS)
    db.commit()


def check(db):
    assert db.execute('PRAGMA foreign_keys').fetchone()==(1,)
    assert db.execute('PRAGMA integrity_check').fetchone()==('ok',)
    assert not list(db.execute('PRAGMA foreign_key_check'))
    answers = {key:list(db.execute(sql)) for key,_,_,sql in QUESTIONS}
    assert answers['01_ancestors']==[(7,384),(9,1536)]
    assert answers['03_merge']==[(5,1235)]
    assert answers['04_open'] and answers['11_primitive']==[('DO',1)]
    assert answers['08_phase']==[(19,50,4,0,1)]
    assert len(answers['09_shared_digit'])==10
    assert [r[2] for r in answers['10_triple']]==[7,4,3,10,2,3,10,4,1]
    assert len(answers['13_shared_suffix'])==len(answers['04_open'])==54
    assert (27,40,1822,None,70) in answers['13_shared_suffix']
    for n,distance in db.execute('SELECT * FROM distance_to_one'):
        for _ in range(distance):
            assert n!=1
            n=step(n)
        assert n==1
    assert len(answers['06_rule_identity'])==2
    assert any(row[0]=='DOD' for row in answers['07_self_exclusion'])
    for w,c,p,q,b,lower,ret in db.execute("SELECT * FROM path_form"):
        rule = compile_word(w)
        assert (p,q,b)==affine(w) and lower==rule.floor and c==code_of(rule)
        assert ret==(b//(p-q) if p>q and b>0 and b%(p-q)==0 else None)
    counts={t:db.execute('SELECT COUNT(*) FROM '+t).fetchone()[0]
            for t in ('integer_state','orbit','step','visit','rule','path','path_form','question')}
    assert counts['path_form']==counts['path']==2047 and counts['rule']==813
    print(counts)
    for (y,) in db.execute('SELECT n FROM target'):
        actual = set(db.execute('SELECT ancestor,word FROM compatible WHERE target=? AND proper',(y,)))
        direct = {pair for d in range(11) for pair in layer(y,d,minimum=True)}
        assert actual==direct
    for bad in ["INSERT INTO step VALUES(99999,1)",
                "INSERT INTO rule VALUES('01')",
                "INSERT INTO path(word,code) VALUES('DDDDDDDDDDO','12')",
                "INSERT INTO path(word,code) VALUES('DDDDDDDDDDDD','0')",
                "INSERT INTO visit(start_n,position,n,previous_n) VALUES(3,200,1,2)",
                "INSERT INTO visit(start_n,position,n,previous_n) VALUES(3,201,1,NULL)",
                "INSERT INTO step VALUES(100001,4)"]:
        db.execute('SAVEPOINT bad')
        try:
            db.execute('INSERT INTO integer_state VALUES(100001)')
            db.execute(bad)
        except sqlite3.IntegrityError:
            pass
        else:
            raise AssertionError(bad)
        finally:
            db.execute('ROLLBACK TO bad')
            db.execute('RELEASE bad')
    print('Every catalog query ran, ten proper-path sets agree, invalid rows rejected.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('output',nargs='?',help='New .sqlite path. Omit for an in-memory test.')
    args=p.parse_args()
    if args.output and Path(args.output).exists():
        p.error('Choose a new output path')
    conn=sqlite3.connect(':memory:')
    populate(conn)
    check(conn)
    if args.output:
        file=sqlite3.connect(args.output)
        conn.backup(file)
        file.close()
    conn.close()
