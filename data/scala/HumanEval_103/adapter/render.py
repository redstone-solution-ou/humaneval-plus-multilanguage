def render(case, args, expected) -> str:
    n, m = args
    if isinstance(expected, str):
        exp = L.str(expected)
    else:
        exp = L.long(expected)
    return f"check({L.int(case)}, {L.long(n)}, {L.long(m)}, {exp})"
