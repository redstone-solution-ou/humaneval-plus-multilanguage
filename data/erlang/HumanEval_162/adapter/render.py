def render(case, args, expected) -> str:
    text = L.str(args[0])
    want = L.atom("undefined") if expected is None else L.str(expected)
    return f"check({L.int(case)}, {text}, {want})"
