def render(case, args, expected) -> str:
    q, w = args
    items = ", ".join(L.long(x) for x in q)
    return f"check({L.int(case)}, List[Long]({items}), {L.long(w)}, {L.bool(expected)})"
