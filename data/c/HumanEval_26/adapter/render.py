def render(case, args, expected):
    numbers = args[0]
    return "test_check(%d, %s, %d, %s, %d)" % (
        case,
        L.array("int64_t", [L.int(x) for x in numbers]),
        len(numbers),
        L.array("int64_t", [L.int(x) for x in expected]),
        len(expected),
    )
