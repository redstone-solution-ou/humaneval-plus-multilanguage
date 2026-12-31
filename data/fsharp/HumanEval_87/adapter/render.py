def render(case, args, expected):
    lst, x = args
    rows = L.list([L.list([L.int64(v) for v in row]) for row in lst])
    coords = L.list(["(" + ", ".join(L.int64(v) for v in pair) + ")" for pair in expected])
    return f"check {case} {rows} ({L.int64(x)}) {coords}"
