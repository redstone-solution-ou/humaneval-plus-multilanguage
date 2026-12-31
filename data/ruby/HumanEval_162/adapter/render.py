def render(case, args, expected) -> str:
    text = args[0]
    want = L.nil() if expected is None else L.str(expected)
    return f"check({L.int(case)}, {L.str(text)}, {want})"
