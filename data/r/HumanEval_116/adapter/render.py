def render(case, args, expected) -> str:
    def vector(items):
        if len(items) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(item) for item in items) + ")"

    return "check(" + ", ".join([L.int(case), vector(args[0]), vector(expected)]) + ")"
