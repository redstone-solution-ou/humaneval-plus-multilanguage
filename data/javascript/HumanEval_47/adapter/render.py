def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    numbers = "[" + ", ".join(number(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {number(expected)})"
