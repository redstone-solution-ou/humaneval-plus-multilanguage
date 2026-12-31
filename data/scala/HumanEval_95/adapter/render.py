def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.none()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            if -(2 ** 63) <= v < 2 ** 63:
                return L.long(v)
            return L.bigint(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "List[Any](" + ", ".join(value(x) for x in v) + ")"
        if isinstance(v, dict):
            return "Map[Any, Any](" + ", ".join(
                "(" + value(k) + ", " + value(x) + ")" for k, x in v.items()
            ) + ")"
        raise TypeError("unsupported value: %r" % (v,))

    entries = ", ".join(
        "(" + L.str(k) + ", " + value(v) + ")" for k, v in args[0].items()
    )
    return "check(%s, Map[String, Any](%s), %s)" % (
        L.int(case),
        entries,
        L.bool(expected),
    )
