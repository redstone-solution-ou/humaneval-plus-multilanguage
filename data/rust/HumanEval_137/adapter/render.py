def render(case, args, expected):
    def value(v):
        if isinstance(v, str):
            return "Value::Str(" + L.string(v) + ")"
        if isinstance(v, float):
            return "Value::Float(" + L.float(v) + ")"
        return "Value::Int(" + L.int(v) + ")"

    a, b = args
    result = L.none() if expected is None else "Some(" + value(expected) + ")"
    return "check(" + ", ".join([str(case), value(a), value(b), result]) + ")"
