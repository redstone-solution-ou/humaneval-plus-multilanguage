def render(case, args, expected) -> str:
    text = L.str(args[0])
    want = L.undef() if expected is None else L.str(expected)
    return f"check({case}, {text}, {want})"
