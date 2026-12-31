def render(case, args, expected) -> str:
    def doubles(values):
        return "new double[]{" + ", ".join(L.double(float(v)) for v in values) + "}"

    return f"check({case}, {doubles(args[0])}, {doubles(expected)})"
