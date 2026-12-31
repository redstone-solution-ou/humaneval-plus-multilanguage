def render(case, args, expected) -> str:
    arr = args[0]
    items = [L.int(x) for x in arr]
    return "test_check(%d, %s, %s, %s)" % (
        case,
        L.array("int64_t", items),
        L.int(len(arr)),
        L.int(expected),
    )
