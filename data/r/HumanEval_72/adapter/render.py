def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    q, w = args
    if len(q) == 0:
        vector = "numeric(0)"
    else:
        vector = "c(" + ", ".join(number(x) for x in q) + ")"
    return "check(" + ", ".join([L.int(case), vector, number(w), L.bool(expected)]) + ")"
