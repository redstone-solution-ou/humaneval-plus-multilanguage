def render(case, args, expected):
    lst, x = args
    rows = L.array("const int64_t *", [L.array("int64_t", [L.int(v) for v in row]) for row in lst])
    lens = L.array("size_t", [L.int(len(row)) for row in lst])
    coords = L.array("coord_t", ["{" + ", ".join(L.int(v) for v in pair) + "}" for pair in expected])
    return "test_check(%d, %s, %s, %d, %s, %s, %d)" % (
        case, rows, lens, len(lst), L.int(x), coords, len(expected))
