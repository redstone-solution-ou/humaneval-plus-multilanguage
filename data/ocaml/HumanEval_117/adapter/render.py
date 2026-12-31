def render(case, args, expected):
    s, n = args
    words = "[" + "; ".join(L.str(w) for w in expected) + "]"
    return f"check {L.int(case)} {L.str(s)} {L.int(n)} {words}"
