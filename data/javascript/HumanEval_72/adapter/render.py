def render(case, args, expected) -> str:
    q, w = args

    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    items = ", ".join(number(x) for x in q)
    return f"check({L.int(case)}, [{items}], {L.int(w)}, {L.bool(expected)})"
