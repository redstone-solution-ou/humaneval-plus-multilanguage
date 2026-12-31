def render(case, args, expected) -> str:
    strings = "[" + ", ".join(L.str(s) for s in args[0]) + "]"
    want = L.null() if expected is None else L.str(expected)
    return f"check({case}, {strings}, {want})"
