def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.nil()
        if isinstance(v, bool):
            return L.int(int(v))
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        return L.str(v)

    a, b = args
    return f"check({L.int(case)}, {value(a)}, {value(b)}, {value(expected)})"
