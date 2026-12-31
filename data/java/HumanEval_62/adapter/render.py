def render(case, args, expected) -> str:
    def doubles(values):
        return "new double[] {" + ", ".join(L.double(v) for v in values) + "}"

    return "check(" + L.int(case) + ", " + doubles(args[0]) + ", " + doubles(expected) + ")"
