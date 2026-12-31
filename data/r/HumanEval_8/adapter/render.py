def render(case, args, expected) -> str:
    def vector(values):
        items = [L.num(int(v)) for v in values]
        if not items:
            return "numeric(0)"
        return "c(" + ", ".join(items) + ")"

    return "check(" + L.int(case) + ", " + vector(args[0]) + ", " + vector(expected) + ")"
