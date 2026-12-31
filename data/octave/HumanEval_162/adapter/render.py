def render(case, args, expected) -> str:
    text = L.str(args[0])
    want = L.empty() if expected is None else L.str(expected)
    return f"check({L.num(case)}, {text}, {want})"
