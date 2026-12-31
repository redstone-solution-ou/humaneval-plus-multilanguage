def render(case, args, expected):
    return "test_check(%d, %s, %s)" % (case, L.double(args[0]), L.double(expected))
