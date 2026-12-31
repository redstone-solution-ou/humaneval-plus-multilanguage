def render(case, args, expected) -> str:
    def ints(values):
        return "&[" + ", ".join(L.int(v) for v in values) + "]"

    return f"check({case}, {ints(args[0])}, {ints(expected)})"
