def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.nothing()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.float(v)
        v = int(v)
        if -2**63 <= v < 2**63:
            return L.int(v)
        return L.bigint(v)

    a, b = args
    return f"check({case}, {value(a)}, {value(b)}, {value(expected)})"
