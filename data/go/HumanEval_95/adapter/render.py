def render(case, args, expected):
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
        if isinstance(v, (list, tuple)):
            return "[]any{" + ", ".join(value(x) for x in v) + "}"
        if isinstance(v, dict):
            return mapping(v)
        raise TypeError("unsupported value: %r" % (v,))

    def mapping(d):
        items = ", ".join(L.str(k) + ": " + value(v) for k, v in d.items())
        return "map[string]any{" + items + "}"

    return "check(t, %d, %s, %s)" % (case, mapping(args[0]), L.bool(expected))
