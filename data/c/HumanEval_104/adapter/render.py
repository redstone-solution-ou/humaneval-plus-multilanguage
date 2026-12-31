def render(case, args, expected):
    x = args[0]
    return "test_check(%d, %s, %d, %s, %d)" % (
        case,
        L.array("int64_t", [L.int(v) for v in x]),
        len(x),
        L.array("int64_t", [L.int(v) for v in expected]),
        len(expected),
    )
