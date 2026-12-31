def render(case, args, expected):
    def number(value):
        # A bool is the integer 0 or 1 here: Erlang booleans are atoms, not numbers.
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    def numbers(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return f"check({L.int(case)}, {numbers(args[0])}, {numbers(expected)})"
