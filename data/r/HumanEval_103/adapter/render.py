def render(case, args, expected) -> str:
    n, m = args
    if isinstance(expected, str):
        want = L.str(expected)
    else:
        want = L.num(expected)
    return f"check({L.int(case)}, {L.num(n)}, {L.num(m)}, {want})"
