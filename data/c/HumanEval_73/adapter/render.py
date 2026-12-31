def render(case, args, expected):
    arr = args[0]
    items = L.array("int64_t", [L.int(v) for v in arr])
    return f"test_check({case}, {items}, {len(arr)}, {L.int(expected)})"
