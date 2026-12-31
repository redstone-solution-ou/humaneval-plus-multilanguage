def render(case, args, expected) -> str:
    return "test_check(%d, %s, %s)" % (case, L.int(args[0]), L.int(expected))
