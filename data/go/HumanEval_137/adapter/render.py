def render(case, args, expected):
    def value(v):
        if v is None:
            return L.nil()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return "float64(" + L.float(v) + ")"
        return L.int(v)

    a, b = args
    return "check(t, " + ", ".join([L.int(case), value(a), value(b), value(expected)]) + ")"
