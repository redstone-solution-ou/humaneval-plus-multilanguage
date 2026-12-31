def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    q, w = args
    items = ", ".join(num(x) for x in q)
    return f"check({case}, [{items}], {num(w)}, {L.bool(expected)})"
