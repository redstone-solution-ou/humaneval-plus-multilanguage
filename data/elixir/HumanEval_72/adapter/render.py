def render(case, args, expected) -> str:
    q, w = args

    def number(x):
        return L.float(x) if isinstance(x, float) else L.int(x)

    items = ", ".join(number(x) for x in q)
    return f"check({L.int(case)}, [{items}], {L.int(w)}, {L.bool(expected)})"
