def render(case, args, expected) -> str:
    def num(v):
        return L.float(v) if isinstance(v, float) else L.int(v)

    def arr(vs):
        return "[" + ", ".join(num(v) for v in vs) + "]"

    return f"check({L.int(case)}, {arr(args[0])}, {arr(expected)})"
