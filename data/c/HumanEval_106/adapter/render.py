def render(case, args, expected):
    n = L.int(args[0])
    items = L.array("int64_t", [L.int(v) for v in expected])
    return f"test_check({case}, {n}, {items}, {len(expected)})"
