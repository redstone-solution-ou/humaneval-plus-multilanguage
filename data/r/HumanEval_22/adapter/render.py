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
            return "list(" + ", ".join(value(x) for x in v) + ")"
        if isinstance(v, dict):
            if not v:
                return "list()"
            items = "list(" + ", ".join(value(x) for x in v.values()) + ")"
            if all(isinstance(k, str) for k in v):
                names = "c(" + ", ".join(L.str(k) for k in v) + ")"
                return "setNames(" + items + ", " + names + ")"
            keys = "list(" + ", ".join(value(k) for k in v) + ")"
            return "list(keys = " + keys + ", values = " + items + ")"
        raise TypeError("unsupported value: %r" % (v,))

    if expected:
        want = "c(" + ", ".join(L.int(x) for x in expected) + ")"
    else:
        want = "integer(0)"
    return "check(" + L.int(case) + ", " + value(args[0]) + ", " + want + ")"
