def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    numbers = "[" + ", ".join(num(v) for v in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {num(expected)})"
