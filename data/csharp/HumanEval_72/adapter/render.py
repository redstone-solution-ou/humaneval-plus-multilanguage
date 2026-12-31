def render(case, args, expected) -> str:
    q, w = args
    items = ", ".join(L.double(x) for x in q)
    return f"Check({case}, [{items}], {L.double(w)}, {L.bool(expected)})"
