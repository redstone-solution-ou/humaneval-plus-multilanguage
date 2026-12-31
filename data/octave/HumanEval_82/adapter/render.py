def render(case, args, expected) -> str:
    (string,) = args
    return "check(%s, %s, %s)" % (L.num(case), L.str(string), L.bool(expected))
