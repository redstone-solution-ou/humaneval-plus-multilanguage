def render(case, args, expected):
    return "check %s (%s) %s" % (L.int(case), L.int(args[0]), L.bool(expected))
