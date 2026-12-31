def render(case, args, expected):
    return "test_check(%d, %s, %s)" % (case, L.int(args[0]), L.bool(expected))
