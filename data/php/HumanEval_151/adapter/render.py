def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    numbers = "[" + ", ".join(number(v) for v in args[0]) + "]"
    return f"test_check({L.int(case)}, {numbers}, {L.int(int(expected))})"
