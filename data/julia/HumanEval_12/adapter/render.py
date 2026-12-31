def render(case, args, expected) -> str:
    strings = L.vector("String", [L.str(s) for s in args[0]])
    want = L.nothing() if expected is None else L.str(expected)
    return f"check({case}, {strings}, {want})"
