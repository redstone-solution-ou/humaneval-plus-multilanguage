def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    arr = "[" + ", ".join(number(v) for v in args[0]) + "]"
    return f"check({L.int(case)}, {arr}, {L.int(int(expected))})"
