def render(case, args, expected):
    q, w = args
    items = ", ".join(L.int(x) for x in q)
    return "check(t, %d, []int{%s}, %s, %s)" % (case, items, L.int(w), L.bool(expected))
