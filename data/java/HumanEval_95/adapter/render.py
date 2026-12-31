def render(case, args, expected):
    def scalar(v):
        if v is None:
            return L.null()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.long(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    items = []
    for k, v in args[0].items():
        items.append(scalar(k))
        items.append(scalar(v))
    return "check(%d, mapOf(%s), %s)" % (case, ", ".join(items), L.bool(expected))
