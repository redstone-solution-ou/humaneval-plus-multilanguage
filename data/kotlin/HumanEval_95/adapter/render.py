def render(case, args, expected):
    def value(v):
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
        if isinstance(v, (list, tuple)):
            return "listOf<Any?>(" + ", ".join(value(x) for x in v) + ")"
        if isinstance(v, dict):
            return "mapOf<Any?, Any?>(" + ", ".join(
                "Pair(" + value(k) + ", " + value(x) + ")" for k, x in v.items()
            ) + ")"
        raise TypeError("unsupported value: " + repr(v))

    return "check(" + str(case) + ", " + value(args[0]) + ", " + L.bool(expected) + ")"
