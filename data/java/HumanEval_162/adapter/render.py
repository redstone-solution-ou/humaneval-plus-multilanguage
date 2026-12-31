def render(case, args, expected) -> str:
    want = L.null() if expected is None else L.str(expected)
    return f"check({L.int(case)}, {L.str(args[0])}, {want})"
