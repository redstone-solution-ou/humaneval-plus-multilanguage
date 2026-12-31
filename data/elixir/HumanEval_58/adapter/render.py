def render(case, args, expected):
    def scalar(v):
        if isinstance(v, str):
            return L.str(v)
        # The element type is int64 or str: a bool is the integer 0 or 1.
        return L.int(int(v) if isinstance(v, bool) else v)

    def items(vs):
        return "[" + ", ".join(scalar(v) for v in vs) + "]"

    return "check({}, {}, {}, {})".format(
        L.int(case), items(args[0]), items(args[1]), items(expected)
    )
