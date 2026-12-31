def render(case, args, expected) -> str:
    def number(value):
        if value is None:
            return L.nil()
        if isinstance(value, str):
            return ".string(" + L.str(value) + ")"
        if isinstance(value, float):
            return ".double(" + L.double(value) + ")"
        return ".int(" + L.int(value) + ")"

    a, b = args
    return "check(" + ", ".join([L.int(case), number(a), number(b), number(expected)]) + ")"
