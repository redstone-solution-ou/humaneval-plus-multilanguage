def render(case, args, expected) -> str:
    def lit(v):
        if v is None:
            return L.null()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(lit(x) for x in v) + "]"
        raise TypeError("unsupported value: %r" % (v,))

    return "test_check(%s, %s, %s)" % (L.int(case), lit(args[0]), lit(expected))
