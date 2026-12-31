def render(case, args, expected) -> str:
    def lst(values):
        return "List(" + ", ".join(L.long(v) for v in values) + ")"

    return f"check({L.int(case)}, {lst(args[0])}, {lst(expected)})"
