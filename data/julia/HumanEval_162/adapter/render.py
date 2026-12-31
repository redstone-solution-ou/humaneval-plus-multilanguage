def render(case, args, expected) -> str:
    text = args[0]
    want = L.nothing() if expected is None else L.str(expected)
    return f"check({case}, {L.str(text)}, {want})"
