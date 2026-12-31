def render(case, args, expected):
    def strings(items):
        return "List(" + ", ".join(L.str(item) for item in items) + ")"

    return f"check({L.int(case)}, {strings(args[0])}, {strings(expected)})"
