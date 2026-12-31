def render(case, args, expected):
    s, n = args
    return "test_check(%d, %s, %s, %s)" % (case, L.str(s), L.int(n), L.int(expected))
