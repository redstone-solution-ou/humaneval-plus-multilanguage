def render(case, args, expected):
    s, n = args
    items = ", ".join(L.str(w) for w in expected)
    return f"check {L.int(case)} {L.str(s)} ({L.int(n)}) [{items}]"
