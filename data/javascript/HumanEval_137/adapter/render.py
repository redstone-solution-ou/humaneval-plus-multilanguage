def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, int):
            return L.int(int(v))
        return L.float(v)

    a, b = args
    return f"check({case}, {value(a)}, {value(b)}, {value(expected)})"
