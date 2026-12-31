def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.double(v)
        return L.long(v)

    a, b = args
    return f"check({L.int(case)}, {value(a)}, {value(b)}, {value(expected)})"
