def render(case, args, expected) -> str:
    (s,) = args
    return "check(%s, %s, %s)" % (L.num(case), L.str(s), L.str(expected))
