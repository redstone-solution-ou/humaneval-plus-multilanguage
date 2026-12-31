def render(case, args, expected):
    string, substring = args
    return "test_check(%d, %s, %s, %s)" % (
        case,
        L.str(string),
        L.str(substring),
        L.int(expected),
    )
