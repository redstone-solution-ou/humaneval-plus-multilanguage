def render(case, args, expected):
    arr = args[0]
    items = [L.int(x) for x in arr]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("int64_t", items),
        len(arr),
        L.bool(expected),
    )
