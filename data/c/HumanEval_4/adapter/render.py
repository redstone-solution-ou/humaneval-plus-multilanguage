def render(case, args, expected):
    numbers = args[0]
    items = [L.double(x) for x in numbers]
    return "test_check(%d, %s, %d, %s)" % (
        case,
        L.array("double", items),
        len(items),
        L.double(expected),
    )
