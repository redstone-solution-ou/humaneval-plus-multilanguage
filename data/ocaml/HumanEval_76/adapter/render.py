def render(case, args, expected):
    x, n = args
    return "check %d (%s) (%s) %s" % (case, L.int(x), L.int(n), L.bool(expected))
