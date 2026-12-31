def render(case, args, expected):
    arr = args[0]
    items = L.array("int64_t", [L.int(x) for x in arr])
    if expected is None:
        want = L.null()
    else:
        want = L.array("int64_t", [L.int(expected)])
    return f"test_check({case}, {items}, {len(arr)}, {want})"
