def render(case, args, expected):
    numbers = args[0]
    items = L.array("double", [L.double(x) for x in numbers])
    return "test_check(%d, %s, %d, %s, %s)" % (
        case,
        items,
        len(numbers),
        L.double(expected[0]),
        L.double(expected[1]),
    )
