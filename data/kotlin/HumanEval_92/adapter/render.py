def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.long(value)

    x, y, z = args
    return f"check({case}, {number(x)}, {number(y)}, {number(z)}, {L.bool(expected)})"
