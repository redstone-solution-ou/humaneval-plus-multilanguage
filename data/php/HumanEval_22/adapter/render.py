def render(case, args, expected) -> str:
    def key(k):
        if isinstance(k, str):
            return L.str(k)
        if isinstance(k, int) and not isinstance(k, bool):
            return L.int(k)
        raise TypeError("unsupported key type: " + type(k).__name__)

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
            return "[" + ", ".join(key(k) + " => " + value(x) for k, x in v.items()) + "]"
        raise TypeError("unsupported value type: " + type(v).__name__)

    values = value(args[0])
    result = "[" + ", ".join(L.int(x) for x in expected) + "]"
    return "test_check(" + L.int(case) + ", " + values + ", " + result + ")"
