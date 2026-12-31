def render(case, args, expected) -> str:
    def number(value):
        # The PHP type is int|float: a bool is the integer 0 or 1.
        if isinstance(value, (bool, int)):
            return L.int(int(value))
        return L.float(value)

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return f"test_check({L.int(case)}, {array(args[0])}, {array(expected)})"
