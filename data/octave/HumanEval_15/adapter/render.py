def render(case, args, expected):
    n, = args
    return "check(%s, %s, %s)" % (L.num(case), L.num(n), L.str(expected))
