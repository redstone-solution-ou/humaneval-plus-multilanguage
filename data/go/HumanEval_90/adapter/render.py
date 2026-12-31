def render(case, args, expected) -> str:
    lst = "[]int{" + ", ".join(L.int(v) for v in args[0]) + "}"
    want = L.nil() if expected is None else L.int(expected)
    return f"check(t, {case}, {lst}, {want})"
