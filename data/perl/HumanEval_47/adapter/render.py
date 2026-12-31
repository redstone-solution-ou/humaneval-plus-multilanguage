def render(case, args, expected) -> str:
    def num(value):
        return L.int(value) if isinstance(value, int) else L.float(value)

    numbers = "[" + ", ".join(num(x) for x in args[0]) + "]"
    return f"check({case}, {numbers}, {num(expected)})"
