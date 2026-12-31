def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.long(int(value))

    items = ", ".join(number(value) for value in args[0])
    return f"check({case}, List.<Number>of({items}), {L.long(expected)})"
