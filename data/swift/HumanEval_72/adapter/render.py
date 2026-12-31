def render(case, args, expected) -> str:
    q, w = args
    items = ", ".join(L.double(float(x)) for x in q)
    return f"check({L.int(case)}, [{items}], {L.double(float(w))}, {L.bool(expected)})"
