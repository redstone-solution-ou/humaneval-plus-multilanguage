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
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(value(x) for x in v) + "]"
        if isinstance(v, dict):
            if not v:
                return "{}"
            return "{ " + ", ".join(value(k) + " => " + value(x) for k, x in v.items()) + " }"
        raise TypeError("unsupported value: %r" % (v,))

    return "check(" + ", ".join([L.int(case), value(args[0]), L.bool(expected)]) + ")"
