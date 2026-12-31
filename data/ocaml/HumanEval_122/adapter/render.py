def render(case, args, expected):
    arr, k = args
    items = L.list([L.int(x) for x in arr])
    return f"check {case} {items} ({L.int(k)}) ({L.int(expected)})"
