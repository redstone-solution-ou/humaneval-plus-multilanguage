def render(case, args, expected) -> str:
    def number(value):
        # A bool is the integer 0 or 1 for an integer type.
        if isinstance(value, bool):
            return L.int(int(value))
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return f"check({L.int(case)}, {array(args[0])}, {array(expected)})"
