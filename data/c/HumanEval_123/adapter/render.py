def render(case, args, expected):
    items = [L.int(x) for x in expected]
    return "test_check(%d, %s, %s, %d)" % (
        case,
        L.int(args[0]),
        L.array("int64_t", items),
        len(items),
    )
