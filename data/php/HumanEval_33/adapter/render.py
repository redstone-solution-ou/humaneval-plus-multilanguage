def render(case, args, expected) -> str:
    def scalar(v):
        if isinstance(v, (bool, int)):
            return L.int(int(v))
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unexpected value: %r" % (v,))

    def items(vs):
        return "[" + ", ".join(scalar(v) for v in vs) + "]"

    return "test_check(%s, %s, %s)" % (L.int(case), items(args[0]), items(expected))
