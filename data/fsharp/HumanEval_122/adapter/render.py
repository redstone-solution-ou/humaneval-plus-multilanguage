def render(case, args, expected) -> str:
    arr, k = args
    items = L.list([L.int64(x) for x in arr])
    return f"check {case} ({items}) ({L.int64(k)}) ({L.int64(expected)})"
