def render(case, args, expected):
    def enc(v):
        if v is None:
            return L.null()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            if -2**63 <= v < 2**63:
                return L.long(v)
            return L.bigint(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    a, b = args
    return "Check(%d, %s, %s, %s)" % (case, enc(a), enc(b), enc(expected))
