def render(case, args, expected):
    s0, s1 = args
    return "check(%d, %s, %s, %s)" % (case, L.str(s0), L.str(s1), L.bool(expected))
