def render(case, args, expected) -> str:
    def number(value):
        # A bool is the integer 0 or 1.
        if isinstance(value, int):
            return L.int(int(value))
        return L.float(value)

    numbers = "list(" + ", ".join(number(v) for v in args[0]) + ")"
    return f"check({L.int(case)}, {numbers}, {L.num(expected)})"
