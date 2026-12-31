def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return "test_check(" + L.int(case) + ", " + array(args[0]) + ", " + array(expected) + ")"
