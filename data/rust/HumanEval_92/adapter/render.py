def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return "Number::Float(" + L.float(value) + ")"
        return "Number::Int(" + L.int(value) + ")"

    x, y, z = args
    return "check({}, {}, {}, {}, {})".format(
        case, number(x), number(y), number(z), L.bool(expected)
    )
