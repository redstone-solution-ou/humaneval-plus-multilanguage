def render(case, args, expected):
    n, x, y = args
    return "test_check({}, {}, {}, {}, {})".format(
        case, L.int(n), L.int(x), L.int(y), L.int(expected)
    )
