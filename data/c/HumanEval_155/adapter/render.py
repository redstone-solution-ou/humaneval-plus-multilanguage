def render(case, args, expected):
    return "test_check(%d, %s, %s, %s)" % (
        case,
        L.int(args[0]),
        L.int(expected[0]),
        L.int(expected[1]),
    )
