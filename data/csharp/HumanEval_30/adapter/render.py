def render(case, args, expected) -> str:
    def doubles(values):
        if not values:
            return "new List<double>()"
        return "new List<double> { " + ", ".join(L.double(float(v)) for v in values) + " }"

    return "Check(" + str(case) + ", " + doubles(args[0]) + ", " + doubles(expected) + ")"
