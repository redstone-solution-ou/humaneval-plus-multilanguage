def render(case, args, expected) -> str:
    def item(v):
        return L.undef() if v is None else L.int(v)

    def array(values):
        return "[" + ", ".join(item(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), array(args[0]), array(expected)]) + ")"
