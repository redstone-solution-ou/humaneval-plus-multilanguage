def render(case, args, expected) -> str:
    l = args[0]
    is_float = any(isinstance(x, float) for x in list(l) + list(expected))

    def vector(items):
        if is_float:
            return L.vector("Float64", [L.float(x) for x in items])
        return L.vector("Int64", [L.int(x) for x in items])

    return f"check({case}, {vector(l)}, {vector(expected)})"
