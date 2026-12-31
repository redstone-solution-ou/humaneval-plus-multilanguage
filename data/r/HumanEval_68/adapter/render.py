def render(case, args, expected) -> str:
    def vec(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(v) for v in values) + ")"

    return "check(" + L.int(case) + ", " + vec(args[0]) + ", " + vec(expected) + ")"
