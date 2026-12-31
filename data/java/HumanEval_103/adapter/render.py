def render(case, args, expected) -> str:
    n, m = args
    if isinstance(expected, str):
        want = L.str(expected)
    else:
        want = L.long(expected)
    return f"check({L.int(case)}, {L.long(n)}, {L.long(m)}, {want})"
