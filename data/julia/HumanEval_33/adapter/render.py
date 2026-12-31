def render(case, args, expected):
    l = args[0]
    values = list(l) + list(expected)
    if values and all(isinstance(v, bool) for v in values):
        element_type, encode = "Bool", L.bool
    elif values and all(isinstance(v, str) for v in values):
        element_type, encode = "String", L.str
    elif any(isinstance(v, float) for v in values):
        element_type, encode = "Float64", L.float
    else:
        element_type, encode = "Int64", L.int

    def vector(items):
        return L.vector(element_type, [encode(v) for v in items])

    return f"check({case}, {vector(l)}, {vector(expected)})"
