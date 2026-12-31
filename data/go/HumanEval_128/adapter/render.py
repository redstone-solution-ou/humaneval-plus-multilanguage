def render(case, args, expected):
    arr = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    want = L.nil() if expected is None else L.int(expected)
    return f"check(t, {case}, {arr}, {want})"
