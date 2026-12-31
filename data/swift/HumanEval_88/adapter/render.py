def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(int(v)) for v in values) + "]"

    return "check(" + L.int(case) + ", " + int_list(args[0]) + ", " + int_list(expected) + ")"
