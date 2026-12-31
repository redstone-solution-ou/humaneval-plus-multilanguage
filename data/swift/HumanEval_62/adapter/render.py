def render(case, args, expected) -> str:
    def doubles(values):
        return "[" + ", ".join(L.double(float(v)) for v in values) + "]"

    return "check(" + L.int(case) + ", " + doubles(args[0]) + ", " + doubles(expected) + ")"
