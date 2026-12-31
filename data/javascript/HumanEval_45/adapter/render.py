def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.int(int(value))
        return L.float(value)

    a, h = args
    return f"check({L.int(case)}, {number(a)}, {number(h)}, {number(expected)})"
