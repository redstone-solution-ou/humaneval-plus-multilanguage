def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.float(value)
        # A bool is the integer 0 or 1 here.
        return L.int(int(value))

    def expected_item(value):
        if isinstance(value, float):
            return "approx(" + L.float(value) + ")"
        return scalar(value)

    arg = "[" + ", ".join(scalar(v) for v in args[0]) + "]"
    want = "[" + ", ".join(expected_item(v) for v in expected) + "]"
    return "check(" + L.int(case) + ", " + arg + ", " + want + ")"
