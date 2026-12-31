def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    numbers = "[" + ", ".join(number(value) for value in args[0]) + "]"
    return f"check({case}, {numbers}, {L.bool(expected)})"
