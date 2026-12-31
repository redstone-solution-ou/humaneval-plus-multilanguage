def render(case, args, expected) -> str:
    def floats(values):
        return "[" + ", ".join(L.float(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), floats(args[0]), floats(expected)]) + ")"
