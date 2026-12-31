def render(case, args, expected):
    def floats(values):
        return "&[" + ", ".join(L.float(float(v)) for v in values) + "]"

    return f"check({case}, {floats(args[0])}, {floats(expected)})"
