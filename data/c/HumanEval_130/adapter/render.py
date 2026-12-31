def render(case, args, expected):
    n = args[0]
    items = [L.double(x) for x in expected]
    return "test_check(%d, %s, %s, %d)" % (
        case,
        L.int(n),
        L.array("double", items),
        len(expected),
    )
