def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.nil()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    a, b = args
    return "check(%s, %s, %s, %s)" % (L.int(case), value(a), value(b), value(expected))
