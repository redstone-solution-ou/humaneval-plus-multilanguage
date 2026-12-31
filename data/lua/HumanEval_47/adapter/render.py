def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    numbers = "{" + ", ".join(number(v) for v in args[0]) + "}"
    return f"check({case}, {numbers}, {number(expected)})"
