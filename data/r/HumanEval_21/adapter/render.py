def render(case, args, expected) -> str:
    def vec(values):
        if not values:
            return "numeric(0)"
        return "c(" + ", ".join(L.float(v) for v in values) + ")"

    return "check(" + ", ".join([L.int(case), vec(args[0]), vec(expected)]) + ")"
