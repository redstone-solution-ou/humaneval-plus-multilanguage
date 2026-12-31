def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        # A Python bool is the integer 0 or 1.
        return L.int(int(value))

    numbers = "[" + ", ".join(number(v) for v in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.int(int(expected))})"
