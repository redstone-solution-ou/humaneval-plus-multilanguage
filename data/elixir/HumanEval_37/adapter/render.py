def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    def number_list(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), number_list(args[0]), number_list(expected)]) + ")"
