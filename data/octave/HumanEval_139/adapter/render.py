def render(case, args, expected) -> str:
    n = args[0]
    return "check(%s, %s, %s)" % (L.num(case), L.num(n), L.num(expected))
