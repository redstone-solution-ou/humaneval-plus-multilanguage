def render(case, args, expected) -> str:
    n, m = args
    if isinstance(expected, str):
        want = L.str(expected)
    else:
        want = L.int(expected)
    return f"check(t, {L.int(case)}, {L.int(n)}, {L.int(m)}, {want})"
