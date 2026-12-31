def render(case, args, expected) -> str:
    def number(value):
        return L.float(value) if isinstance(value, float) else L.int(value)

    arr = "[" + ", ".join(number(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {arr}, {L.int(expected)})"
