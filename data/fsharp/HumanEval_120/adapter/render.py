def render(case, args, expected):
    arr, k = args
    arr_text = L.list([L.int64(x) for x in arr])
    expected_text = L.list([L.int64(x) for x in expected])
    return f"check {case} ({arr_text}) ({L.int64(k)}) ({expected_text})"
