def render(case, args, expected) -> str:
    def floats(values):
        return "[]float64{" + ", ".join(L.float(v) for v in values) + "}"

    return "check(t, " + L.int(case) + ", " + floats(args[0]) + ", " + floats(expected) + ")"
