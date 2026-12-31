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
            return objects(v)
        if isinstance(v, dict):
            if not v:
                return "new Dictionary<object, object?>()"
            items = ", ".join("[" + value(k) + "] = " + value(x) for k, x in v.items())
            return "new Dictionary<object, object?> { " + items + " }"
        raise TypeError("unsupported value: " + repr(v))

    def objects(items):
        if not items:
            return "new List<object?>()"
        return "new List<object?> { " + ", ".join(value(x) for x in items) + " }"

    def longs(items):
        if not items:
            return "new List<long>()"
        return "new List<long> { " + ", ".join(L.long(x) for x in items) + " }"

    return "Test.Check(" + str(case) + ", " + objects(args[0]) + ", " + longs(expected) + ")"
