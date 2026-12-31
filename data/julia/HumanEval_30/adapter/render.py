def render(case, args, expected) -> str:
    def floats(values):
        return L.vector("Float64", [L.float(v) for v in values])

    return f"check({case}, {floats(args[0])}, {floats(expected)})"
