def render(case, args, expected) -> str:
    def enc(v):
        if v is None:
            return L.none()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.long(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, list):
            return "List[Any](" + ", ".join(enc(x) for x in v) + ")"
        if isinstance(v, tuple):
            if len(v) == 0:
                return "EmptyTuple"
            if len(v) == 1:
                return "Tuple1(" + enc(v[0]) + ")"
            return "(" + ", ".join(enc(x) for x in v) + ")"
        if isinstance(v, dict):
            items = ", ".join("(" + enc(k) + ", " + enc(x) + ")" for k, x in v.items())
            return "Map[Any, Any](" + items + ")"
        if isinstance(v, (set, frozenset)):
            return "Set[Any](" + ", ".join(enc(x) for x in v) + ")"
        raise TypeError("unsupported value: %r" % (v,))

    values = "List[Any](" + ", ".join(enc(x) for x in args[0]) + ")"
    result = "List[Long](" + ", ".join(L.long(x) for x in expected) + ")"
    return "check(" + str(case) + ", " + values + ", " + result + ")"
