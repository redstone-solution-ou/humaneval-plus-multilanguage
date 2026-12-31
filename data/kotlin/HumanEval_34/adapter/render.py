def render(case, args, expected):
    values = list(args[0]) + list(expected)
    if values and all(isinstance(v, bool) for v in values):
        name, encode = "Boolean", L.bool
    elif any(isinstance(v, str) for v in values):
        name, encode = "String", L.str
    elif any(isinstance(v, float) for v in values):
        name, encode = "Double", L.double
    else:
        name, encode = "Long", L.long

    def render_list(items):
        return "listOf<" + name + ">(" + ", ".join(encode(v) for v in items) + ")"

    return f"check({case}, {render_list(args[0])}, {render_list(expected)})"
