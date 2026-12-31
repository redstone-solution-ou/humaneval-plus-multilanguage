def render(case, args, expected) -> str:
    n, m = args
    want = L.str(expected) if isinstance(expected, str) else L.int(expected)
    return f"check {L.int(case)} {want} {L.int(n)} {L.int(m)}"
