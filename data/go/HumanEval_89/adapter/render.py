def render(case, args, expected) -> str:
    return "check(t, %d, %s, %s)" % (case, L.str(args[0]), L.str(expected))
