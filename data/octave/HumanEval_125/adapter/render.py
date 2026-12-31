def render(case, args, expected) -> str:
    txt = L.str(args[0])
    if isinstance(expected, (list, tuple)):
        want = L.cell([L.str(word) for word in expected])
    else:
        want = L.num(expected)
    return f"check({L.num(case)}, {txt}, {want})"
