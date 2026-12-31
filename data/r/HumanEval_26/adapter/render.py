def render(case, args, expected) -> str:
    def vec(items):
        if not items:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(x) for x in items) + ")"

    return "check(" + ", ".join([L.int(case), vec(args[0]), vec(expected)]) + ")"
