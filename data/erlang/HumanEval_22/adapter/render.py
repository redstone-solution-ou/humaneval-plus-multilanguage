def render(case, args, expected) -> str:
    def term(v):
        if v is None:
            return L.atom("undefined")
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, list):
            return "[" + ", ".join(term(x) for x in v) + "]"
        if isinstance(v, tuple):
            return "{" + ", ".join(term(x) for x in v) + "}"
        if isinstance(v, dict):
            return "#{" + ", ".join(term(k) + " => " + term(x) for k, x in v.items()) + "}"
        raise TypeError("unsupported value: %r" % (v,))

    return "check(%s, %s, %s)" % (L.int(case), term(args[0]), term(expected))
