def render(case, args, expected) -> str:
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return f"check({L.int(case)}, {ints(args[0])}, {ints(expected)})"
