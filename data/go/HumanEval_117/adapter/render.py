def render(case, args, expected):
    s, n = args
    items = ", ".join(L.str(word) for word in expected)
    return f"check(t, {L.int(case)}, {L.str(s)}, {L.int(n)}, []string{{{items}}})"
