def render(case, args, expected) -> str:
    return "test_check(%d, %s, %s)" % (case, L.double(args[0]), L.double(expected))
