def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    values = ", ".join(number(value) for value in args)
    return f"check({case}, {values}, {L.bool(expected)})"
