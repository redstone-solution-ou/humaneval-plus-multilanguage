def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    a, h = args
    return f"check({L.int(case)}, {number(a)}, {number(h)}, {L.float(expected)})"
