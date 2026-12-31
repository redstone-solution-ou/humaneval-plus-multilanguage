def render(case, args, expected) -> str:
    def strings(items):
        if not items:
            return "character(0)"
        return "c(" + ", ".join(L.str(item) for item in items) + ")"

    return "check(" + L.int(case) + ", " + strings(args[0]) + ", " + strings(expected) + ")"
