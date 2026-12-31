def render(case, args, expected):
    return "check(%s, %s, %s)" % (L.int(case), L.num(args[0]), L.bool(expected))
