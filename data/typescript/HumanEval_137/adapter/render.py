def render(case, args, expected):
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.float(v)
        return L.int(v)

    a, b = args
    return f"check({L.int(case)}, {value(a)}, {value(b)}, {value(expected)})"
