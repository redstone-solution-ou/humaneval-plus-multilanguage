def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    numbers = "[" + ", ".join(num(value) for value in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {num(expected)})"
