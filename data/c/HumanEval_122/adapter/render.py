def render(case, args, expected):
    arr, k = args
    items = L.array("int64_t", [L.int(x) for x in arr])
    return f"test_check({case}, {items}, {len(arr)}, {L.int(k)}, {L.int(expected)})"
