def render(case, args, expected) -> str:
    return "check(%s, %s, %s)" % (L.int(case), L.num(args[0]), L.str(expected))
