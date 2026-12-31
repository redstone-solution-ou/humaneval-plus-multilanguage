def render(case, args, expected):
    def strings(values):
        return "List.of(" + ", ".join(L.str(v) for v in values) + ")"

    return f"check({case}, {strings(args[0])}, {strings(expected)})"
