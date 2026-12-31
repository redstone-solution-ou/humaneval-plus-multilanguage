def render(case, args, expected):
    numbers = args[0]
    items = [L.int(x) for x in numbers]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("int64_t", items),
        len(items),
        L.bool(expected),
    )
