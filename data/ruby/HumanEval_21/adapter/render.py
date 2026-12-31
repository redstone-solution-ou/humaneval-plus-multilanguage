def render(case, args, expected) -> str:
    def floats(values):
        return "[" + ", ".join(L.float(v) for v in values) + "]"

    numbers = args[0]
    return f"check({L.int(case)}, {floats(numbers)}, {floats(expected)})"
