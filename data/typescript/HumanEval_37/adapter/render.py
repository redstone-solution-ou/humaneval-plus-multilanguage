def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), array(args[0]), array(expected)]) + ")"
