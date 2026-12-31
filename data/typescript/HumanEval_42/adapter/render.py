def render(case, args, expected) -> str:
    def num(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(int(v))

    def arr(values):
        return "[" + ", ".join(num(v) for v in values) + "]"

    return f"check({L.int(case)}, {arr(args[0])}, {arr(expected)})"
