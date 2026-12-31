def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.double(v)
        if -2**63 <= v < 2**63:
            return L.long(v)
        return L.bigint(v)

    a, b = args
    return f"check({L.int(case)}, {value(a)}, {value(b)}, {value(expected)})"
