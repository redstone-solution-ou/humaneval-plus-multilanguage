def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        # A bool is the integer 0 or 1 for an integer type.
        return L.int(int(value))

    items = ", ".join(number(value) for value in args[0])
    return f"check({L.int(case)}, [{items}], {L.bool(expected)})"
