def render(case, args, expected) -> str:
    def doubles(values):
        return "listOf<Double>(" + ", ".join(L.double(v) for v in values) + ")"

    return f"check({L.int(case)}, {doubles(args[0])}, {doubles(expected)})"
