def render(case, args, expected) -> str:
    arr = "&[" + ", ".join(L.int(x) for x in args[0]) + "]"
    if expected is None:
        want = L.none()
    else:
        want = "Some(" + L.int(expected) + ")"
    return f"check({case}, {arr}, {want})"
