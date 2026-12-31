def render(case, args, expected):
    def value(v):
        if v is None:
            return L.atom("none")
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.float(v)
        return L.int(v)

    a, b = args
    return "check(" + ", ".join([L.int(case), value(a), value(b), value(expected)]) + ")"
