def render(case, args, expected):
    def lit(v):
        if v is None:
            return L.nil()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    a, b = args
    return "(check %d %s %s %s)" % (case, lit(a), lit(b), lit(expected))
