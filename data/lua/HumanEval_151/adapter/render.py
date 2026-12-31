def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    numbers = "{" + ", ".join(number(x) for x in args[0]) + "}"
    return f"check({case}, {numbers}, {L.int(int(expected))})"
