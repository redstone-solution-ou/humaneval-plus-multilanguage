def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    numbers = "[" + ", ".join(number(item) for item in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {number(expected)})"
