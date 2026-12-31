def render(case, args, expected):
    def doubles(values):
        return "listOf<Double>(" + ", ".join(L.double(float(v)) for v in values) + ")"

    return f"check({case}, {doubles(args[0])}, {doubles(expected)})"
