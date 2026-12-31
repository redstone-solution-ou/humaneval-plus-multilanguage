def render(case, args, expected) -> str:
    q, w = args

    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    items = ", ".join(number(value) for value in q)
    return f"check({L.int(case)}, [{items}], {L.int(int(w))}, {L.bool(expected)})"
