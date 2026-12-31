def render(case, args, expected) -> str:
    txt = args[0]
    if isinstance(expected, (list, tuple)):
        want = "[" + ", ".join(L.str(word) for word in expected) + "]"
    else:
        want = L.int(expected)
    return f"check({L.int(case)}, {L.str(txt)}, {want})"
