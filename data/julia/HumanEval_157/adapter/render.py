def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    sides = ", ".join(number(value) for value in args)
    return f"check({case}, {sides}, {L.bool(expected)})"
