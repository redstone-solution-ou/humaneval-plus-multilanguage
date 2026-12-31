def render(case, args, expected) -> str:
    def scalar(v):
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (bool, int)):
            return L.int(int(v))
        return L.float(v)

    def array(items):
        return "[" + ", ".join(scalar(v) for v in items) + "]"

    return "check(" + ", ".join([L.int(case), array(args[0]), array(expected)]) + ")"
