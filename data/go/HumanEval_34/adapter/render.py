def render(case, args, expected):
    values = list(args[0]) + list(expected)
    if any(isinstance(v, str) for v in values):
        name, encode = "string", L.str
    elif any(isinstance(v, float) for v in values):
        name, encode = "float64", L.float
    else:
        name, encode = "int", L.int

    def slice_of(items):
        return "[]" + name + "{" + ", ".join(encode(v) for v in items) + "}"

    return "check(t, " + str(case) + ", " + slice_of(args[0]) + ", " + slice_of(expected) + ")"
