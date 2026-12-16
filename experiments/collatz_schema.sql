-- Collatz question model. SQLite 3.37+ with foreign keys enabled per connection.
-- All data use SHORTENED steps. This is a finite model using 64-bit arithmetic.
PRAGMA foreign_keys = ON;
CREATE TABLE integer_state(
  n INTEGER PRIMARY KEY CHECK(n BETWEEN 1 AND 10000000000000)
) STRICT;
CREATE TABLE step(
  src INTEGER PRIMARY KEY REFERENCES integer_state(n),
  dst INTEGER NOT NULL REFERENCES integer_state(n),
  UNIQUE(src,dst),
  CHECK(dst=CASE src%2 WHEN 0 THEN src/2 ELSE (3*src+1)/2 END)
) STRICT;
CREATE INDEX step_incoming ON step(dst);
-- A rooted orbit here means one observed prefix, extendible by adding visits.
CREATE TABLE orbit(start_n INTEGER PRIMARY KEY REFERENCES integer_state(n)) STRICT;
CREATE TABLE visit(
  start_n INTEGER NOT NULL REFERENCES orbit(start_n),
  position INTEGER NOT NULL CHECK(position>=0),
  n INTEGER NOT NULL REFERENCES integer_state(n),
  previous_n INTEGER,
  previous_position INTEGER GENERATED ALWAYS AS
      (CASE WHEN position>0 THEN position-1 END) VIRTUAL,
  PRIMARY KEY(start_n,position),
  UNIQUE(start_n,position,n),
  FOREIGN KEY(start_n,previous_position,previous_n) REFERENCES visit(start_n,position,n),
  FOREIGN KEY(previous_n,n) REFERENCES step(src,dst),
  CHECK((position=0 AND n=start_n AND previous_n IS NULL) OR
        (position>0 AND previous_n IS NOT NULL))
) STRICT;
CREATE INDEX visit_occurrence ON visit(n,start_n,position);
CREATE VIEW orbit_summary AS
SELECT start_n, max(position) AS last_position, max(n) AS peak,
       min(CASE WHEN n=1 THEN position END) AS first_one,
       CASE WHEN min(n)=1 THEN 'reached 1'
            WHEN count(*)>count(DISTINCT n) THEN 'repeat observed'
            ELSE 'prefix only' END AS observed
FROM visit GROUP BY start_n;

-- A finite certificate assembled across starts. Exclude the outgoing edge
-- from 1. Since each source has only one successor, no other cycle can enter.
CREATE VIEW distance_to_one AS
WITH RECURSIVE known(n,distance) AS (
  VALUES(1,0) UNION ALL
  SELECT src,distance+1 FROM step JOIN known ON dst=known.n WHERE src<>1
)
SELECT n,distance FROM known;

-- Store projections once as definitions. Digits are derived least significant first.
CREATE TABLE radix(base INTEGER PRIMARY KEY CHECK(base BETWEEN 2 AND 36)) STRICT;
CREATE VIEW digit AS
WITH RECURSIVE expansion(n,base,place,remaining) AS (
 SELECT n,base,0,n FROM integer_state CROSS JOIN radix
 UNION ALL
 SELECT n,base,place+1,remaining/base FROM expansion WHERE remaining>=base
)
SELECT n,base,place,remaining%base AS value FROM expansion;
CREATE TABLE modulus(m INTEGER PRIMARY KEY CHECK(m BETWEEN 5 AND 100000 AND m%2=1 AND m%3<>0)) STRICT;
-- The exact phase is exp(2*pi*i*exponent/m). No floating point equality test.
CREATE VIEW phase AS SELECT n,m,n%m AS exponent FROM integer_state CROSS JOIN modulus;

-- Arithmetic unit-path predicate only. Prefix is required, last trit forbidden.
-- The special '0' is the rule for zero odd steps.
CREATE TABLE rule(
  code TEXT PRIMARY KEY NOT NULL
    CHECK(instr(code,char(0))=0 AND (code='0' OR
     (length(code)>=2 AND substr(code,1,1) IN ('1','2') AND code NOT GLOB '*[^012]*')))
) STRICT;
CREATE VIEW rule_form AS
WITH RECURSIVE decode(code,i,a,q) AS (
 SELECT code,0,0,1 FROM rule WHERE length(code)<=19
 UNION ALL
 SELECT code,i+1,a+q*CAST(substr(code,i+1,1) AS INTEGER),q*3
 FROM decode WHERE i<length(code)
)
SELECT code,i-1 AS odd_count,q/3 AS required_modulus,a%(q/3) AS required_residue,
       q AS forbidden_modulus,a AS forbidden_residue FROM decode WHERE i=length(code);

-- The empty word is the root. Every longer path references its immediate prefix.
CREATE TABLE path(
  word TEXT PRIMARY KEY NOT NULL CHECK(length(word)<=18 AND instr(word,char(0))=0
                                     AND word NOT GLOB '*[^DO]*'),
  code TEXT NOT NULL REFERENCES rule(code),
  parent TEXT GENERATED ALWAYS AS
     (CASE WHEN length(word)>0 THEN substr(word,1,length(word)-1) END) VIRTUAL REFERENCES path(word),
  CHECK(length(code)=1+length(replace(word,'D','')))
) STRICT;
CREATE INDEX path_by_parent ON path(parent);
CREATE INDEX path_by_rule ON path(code);
-- Recursive evaluation of x=(p*y-b)/q and lower bounds for a proper incoming path.
CREATE VIEW path_form AS
WITH RECURSIVE walk(word,code,p,q,b,strict_floor) AS (
 SELECT word,code,1,1,0,1 FROM path WHERE word=''
 UNION ALL
 SELECT t.word,t.code,2*w.p,w.q*i.mult,2*w.b+i.bit*w.q,
    CASE WHEN 2*w.p>w.q*i.mult THEN
      max(w.strict_floor,1+(2*w.b+i.bit*w.q)/(2*w.p-w.q*i.mult)) END
 FROM walk w JOIN path t ON t.parent=w.word
 JOIN (SELECT 'D' op,1 mult,0 bit UNION ALL SELECT 'O',3,1) i ON i.op=substr(t.word,-1)
)
SELECT word,code,p,q,b,strict_floor,
  CASE WHEN length(word)>0 AND p>q AND b>0 AND b%(p-q)=0 THEN b/(p-q) END AS return_target
FROM walk;

-- Check the rule against the entire word at insert time. No application UDF.
CREATE TRIGGER valid_path AFTER INSERT ON path BEGIN
  SELECT CASE WHEN NOT EXISTS (
    WITH RECURSIVE calc(i,p,q,b,a) AS (
      SELECT 0,1,1,0,0
      UNION ALL
      SELECT i+1,2*p,CASE WHEN substr(NEW.word,i+1,1)='O' THEN 3*q ELSE q END,
        2*b+CASE WHEN substr(NEW.word,i+1,1)='O' THEN q ELSE 0 END,
        CASE WHEN i<length(NEW.code) THEN
          3*a+CAST(substr(NEW.code,length(NEW.code)-i,1) AS INTEGER) ELSE a END
      FROM calc WHERE i<length(NEW.word)+1
    )
    SELECT 1 FROM calc WHERE i=length(NEW.word)+1 AND (p*a-b)%(3*q)=0
  ) THEN RAISE(ABORT,'word disagrees with unit rule') END;
END;
-- The final dummy D above doubles the numerator so code length d+1 also decodes.
CREATE TRIGGER path_immutable BEFORE UPDATE ON path BEGIN
 SELECT RAISE(ABORT,'replace paths via delete and checked insert');
END;

CREATE TABLE target(n INTEGER PRIMARY KEY REFERENCES integer_state(n) CHECK(n<=1000000000000)) STRICT;
CREATE VIEW compatible AS
SELECT t.n AS target,w.word,w.code,(w.p*t.n-w.b)/w.q AS ancestor,
       coalesce(t.n>=w.strict_floor,0) AS proper
FROM target t CROSS JOIN path_form w
WHERE (w.p*t.n-w.b)%w.q=0 AND (w.p*t.n-w.b)%(3*w.q)<>0;

-- Multiplication by q is invertible. When p=q mod m, the inverse map is a
-- translation. A nonzero shift contradicts closure, even if the path exists.
CREATE VIEW obstruction AS
SELECT word,m,p,q,b FROM path_form CROSS JOIN modulus
WHERE (p-q)%m=0 AND b%m<>0;

CREATE TABLE family(
  name TEXT PRIMARY KEY NOT NULL,
  meaning TEXT NOT NULL
) STRICT;
CREATE TABLE member(
  name TEXT NOT NULL REFERENCES family(name),
  word TEXT NOT NULL REFERENCES path(word),
  PRIMARY KEY(name,word)
) STRICT;
CREATE TABLE question(
  id TEXT PRIMARY KEY NOT NULL, prompt TEXT NOT NULL, scope TEXT NOT NULL,
  sql_text TEXT NOT NULL CHECK(length(sql_text)>0)
) STRICT;
CREATE TABLE metadata(key TEXT PRIMARY KEY NOT NULL,value TEXT NOT NULL) STRICT;
