def render(case, args, expected) -> str:
    txt = L.str(args[0])
    if isinstance(expected, (list, tuple)):
        want = L.vector("String", [L.str(word) for word in expected])
    else:
        want = L.int(expected)
    return f"check({case}, {txt}, {want})"
