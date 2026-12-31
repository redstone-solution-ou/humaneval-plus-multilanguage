def render(case, args, expected):
    grid, k = args
    rows = [L.array("int64_t", [L.int(x) for x in row]) for row in grid]
    return "test_check(%d, %s, %d, %s, %s, %d)" % (
        case,
        L.array("const int64_t *", rows),
        len(grid),
        L.int(k),
        L.array("int64_t", [L.int(x) for x in expected]),
        len(expected),
    )
