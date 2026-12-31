def render(case, args, expected) -> str:
    def array(values):
        return "[" + ", ".join(L.double(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), array(args[0]), array(expected)]) + ")"
