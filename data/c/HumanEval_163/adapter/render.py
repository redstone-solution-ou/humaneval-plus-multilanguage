def render(case, args, expected):
    a, b = args
    items = L.array("int64_t", [L.int(x) for x in expected])
    return f"test_check({case}, {L.int(a)}, {L.int(b)}, {items}, {len(expected)})"
