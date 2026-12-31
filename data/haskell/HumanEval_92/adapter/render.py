def render(case, args, expected):
    def number(v):
        if isinstance(v, float):
            return "(FloatNum (" + L.double(v) + "))"
        return "(IntNum (" + L.int(v) + "))"

    values = " ".join(number(v) for v in args)
    return "check " + str(case) + " " + values + " " + L.bool(expected)
