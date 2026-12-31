def render(case, args, expected) -> str:
    def lit(value):
        if value is None:
            return L.nil()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.float(value)
        if isinstance(value, str):
            return L.str(value)
        raise TypeError(f"unsupported value type: {type(value).__name__}")

    a, b = args
    return f"check({L.int(case)}, {lit(a)}, {lit(b)}, {lit(expected)})"
