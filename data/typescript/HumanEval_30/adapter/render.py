def render(case, args, expected) -> str:
    def numbers(values):
        return "[" + ", ".join(L.float(v) for v in values) + "]"

    return f"check({L.int(case)}, {numbers(args[0])}, {numbers(expected)})"
