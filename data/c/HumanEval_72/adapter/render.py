def render(case, args, expected):
    q, w = args
    items = [L.double(x) for x in q]
    return "test_check(%d, %s, %s, %s, %s)" % (
        case,
        L.array("double", items),
        L.int(len(q)),
        L.double(w),
        L.bool(expected),
    )
