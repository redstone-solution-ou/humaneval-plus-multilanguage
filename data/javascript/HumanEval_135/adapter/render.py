def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    arr = "[" + ", ".join(number(value) for value in args[0]) + "]"
    return f"check({L.int(case)}, {arr}, {L.int(expected)})"
