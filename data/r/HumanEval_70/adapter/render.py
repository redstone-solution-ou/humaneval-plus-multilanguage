def render(case, args, expected) -> str:
    def vec(values):
        if not values:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(v) for v in values) + ")"

    return "check(" + L.int(case) + ", " + vec(args[0]) + ", " + vec(expected) + ")"
