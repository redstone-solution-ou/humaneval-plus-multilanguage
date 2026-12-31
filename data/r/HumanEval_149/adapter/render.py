def render(case, args, expected) -> str:
    def strings(values):
        if not values:
            return "character(0)"
        return "c(" + ", ".join(L.str(v) for v in values) + ")"

    return f"check({L.int(case)}, {strings(args[0])}, {strings(expected)})"
