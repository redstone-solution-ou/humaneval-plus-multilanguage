def render(case, args, expected) -> str:
    def value(v):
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
            return "[" + ", ".join(value(x) for x in v) + "]"
        if isinstance(v, dict):
            return mapping(v)
        raise TypeError("unsupported value: %r" % (v,))

    def mapping(d):
        entries = ", ".join("[" + value(k) + ", " + value(v) + "]" for k, v in d.items())
        return "new Map<string | number, unknown>([" + entries + "])"

    return "check(" + L.int(case) + ", " + mapping(args[0]) + ", " + L.bool(expected) + ")"
