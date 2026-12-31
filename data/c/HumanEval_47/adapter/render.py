def render(case, args, expected):
    l = args[0]
    items = [L.double(x) for x in l]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("double", items),
        len(l),
        L.double(expected),
    )
