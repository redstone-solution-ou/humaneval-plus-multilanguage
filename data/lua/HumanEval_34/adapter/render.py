def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.float(value)
        # A bool is the integer 0 or 1.
        return L.int(int(value))

    def items(values):
        return "{" + ", ".join(scalar(value) for value in values) + "}"

    return f"check({case}, {items(args[0])}, {items(expected)})"
