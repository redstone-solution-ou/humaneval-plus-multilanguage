def render(case, args, expected) -> str:
    return "check(%d, %s, %s)" % (case, L.int(args[0]), L.bool(expected))
