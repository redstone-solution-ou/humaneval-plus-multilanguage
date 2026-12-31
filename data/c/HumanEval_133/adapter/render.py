def render(case, args, expected):
    lst = args[0]
    items = [L.double(x) for x in lst]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("double", items),
        len(lst),
        L.int(expected),
    )
