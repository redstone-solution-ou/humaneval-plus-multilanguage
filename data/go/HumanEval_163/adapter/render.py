def render(case, args, expected):
    a, b = args
    items = ", ".join(L.int(x) for x in expected)
    return f"check(t, {L.int(case)}, {L.int(a)}, {L.int(b)}, []int{{{items}}})"
