def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        # A bool is the integer 0 or 1 here.
        return L.int(int(value))

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return f"check({case}, {array(args[0])}, {array(expected)})"
