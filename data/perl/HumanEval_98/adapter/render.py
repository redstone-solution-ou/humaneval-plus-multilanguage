def render(case, args, expected) -> str:
    return "check(%d, %s, %s)" % (case, L.str(args[0]), L.int(expected))
