import indep4 as I
orig = I.ceil
def run(mode, Smax, b, extra):
    I.ceil = lambda x: orig(x) + extra
    try: st = I.run(mode, Smax, b)
    finally: I.ceil = orig
    return {k: v for k, v in st.items() if k not in ('list','maxratio','hits')}, len(st['hits'])
for args in [('mixed', 13, 4), ('mixed', 14, 4), ('mixed', 18, 3)]:
    for extra in (0, 2):
        print(args, 'extra V range', extra, run(*args, extra))
