def render(case, args, expected):
    q, w = args
    items = ", ".join(L.long(x) for x in q)
    return f"check({case}, listOf({items}), {L.long(w)}, {L.bool(expected)})"
