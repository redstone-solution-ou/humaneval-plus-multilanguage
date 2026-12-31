def render(case, args, expected):
    return "check(%s, %s, %s)" % (L.num(case), L.float(args[0]), L.float(expected))
