def render(case, args, expected):
    arr = args[0]
    items = [L.double(float(v)) for v in arr]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("double", items),
        len(arr),
        L.int(expected),
    )
