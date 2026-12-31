def render(case, args, expected):
    lst = args[0]
    items = [L.int(x) for x in lst]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("int64_t", items),
        len(lst),
        L.bool(expected),
    )
