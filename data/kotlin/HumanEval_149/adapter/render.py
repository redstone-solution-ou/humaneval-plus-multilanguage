def render(case, args, expected) -> str:
    def strings(values):
        return "listOf(" + ", ".join(L.str(v) for v in values) + ")"

    return f"check({L.int(case)}, {strings(args[0])}, {strings(expected)})"
