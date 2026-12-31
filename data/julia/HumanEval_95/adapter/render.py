def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.nothing()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    pairs = ", ".join(value(k) + " => " + value(v) for k, v in args[0].items())
    return "check(%d, Dict{Any, Any}(%s), %s)" % (case, pairs, L.bool(expected))
