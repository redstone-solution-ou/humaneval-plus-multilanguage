def render(case, args, expected):
    def strings(items):
        return "listOf<String>(" + ", ".join(L.str(s) for s in items) + ")"

    return f"check({case}, {strings(args[0])}, {strings(expected)})"
