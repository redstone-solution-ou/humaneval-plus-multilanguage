def render(case, args, expected) -> str:
    def number(value):
        return L.int(value) if isinstance(value, int) else L.float(value)

    numbers = "[" + ", ".join(number(value) for value in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.int(expected)})"
