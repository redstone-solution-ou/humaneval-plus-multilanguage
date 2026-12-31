def render(case, args, expected) -> str:
    l = args[0]
    is_float = any(isinstance(v, float) for v in list(l) + list(expected))

    def vector(values):
        if is_float:
            return L.vector("Float64", [L.float(float(v)) for v in values])
        return L.vector("Int64", [L.int(int(v)) for v in values])

    return f"check({case}, {vector(l)}, {vector(expected)})"
