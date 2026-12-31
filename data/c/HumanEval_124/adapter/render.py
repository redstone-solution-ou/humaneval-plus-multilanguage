def render(case, args, expected) -> str:
    return "test_check(%d, %s, %s)" % (case, L.str(args[0]), L.bool(expected))
