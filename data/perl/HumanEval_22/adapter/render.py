def render(case, args, expected) -> str:
    def enc(v):
        if v is None:
            return L.undef()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(enc(x) for x in v) + "]"
        if isinstance(v, dict):
            return "{" + ", ".join(enc(k) + " => " + enc(x) for k, x in v.items()) + "}"
        raise TypeError("unsupported value: %r" % (v,))

    return "check(%s, %s, %s)" % (L.int(case), enc(args[0]), enc(expected))
