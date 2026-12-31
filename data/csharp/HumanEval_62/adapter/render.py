def render(case, args, expected) -> str:
    def doubles(values):
        if not values:
            return "new double[] { }"
        return "new double[] { " + ", ".join(L.double(v) for v in values) + " }"

    return f"Check({case}, {doubles(args[0])}, {doubles(expected)})"
