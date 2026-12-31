def render(case, args, expected) -> str:
    strs = "[]string{" + ", ".join(L.str(s) for s in args[0]) + "}"
    if expected is None:
        want = L.str("") + ", " + L.bool(False)
    else:
        want = L.str(expected) + ", " + L.bool(True)
    return f"check(t, {case}, {strs}, {want})"
