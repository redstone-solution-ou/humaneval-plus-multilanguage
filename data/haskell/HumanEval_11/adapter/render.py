def render(case, args, expected) -> str:
    a, b = args
    return "check %d %s %s %s" % (case, L.str(a), L.str(b), L.str(expected))
