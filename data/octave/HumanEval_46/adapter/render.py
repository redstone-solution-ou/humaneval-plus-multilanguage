def render(case, args, expected):
    return "check(%s, %s, %s)" % (L.num(case), L.num(args[0]), L.num(expected))
