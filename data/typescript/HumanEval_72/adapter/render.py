def render(case, args, expected) -> str:
    def num(value):
        return L.int(value) if isinstance(value, int) else L.float(value)

    q, w = args
    items = ", ".join(num(x) for x in q)
    return f"check({L.int(case)}, [{items}], {num(w)}, {L.bool(expected)})"
