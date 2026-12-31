def render(case, args, expected) -> str:
    def strings(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    return "check(" + ", ".join([L.int(case), strings(args[0]), strings(expected)]) + ")"
