def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    numbers = "[" + ", ".join(num(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {num(expected)})"
