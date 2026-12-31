def render(case, args, expected) -> str:
    def number(value):
        return L.float(value) if isinstance(value, float) else L.int(value)

    q, w = args
    items = ", ".join(number(x) for x in q)
    return f"check({case}, {{{items}}}, {number(w)}, {L.bool(expected)})"
