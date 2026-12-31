def render(case, args, expected):
    def value(v):
        if v is None:
            return "NullValue"
        if isinstance(v, bool):
            return "BoolValue " + L.bool(v)
        if isinstance(v, int):
            return "IntValue (" + L.int(v) + ")"
        if isinstance(v, float):
            return "DoubleValue (" + L.double(v) + ")"
        if isinstance(v, str):
            return "StringValue " + L.str(v)
        if isinstance(v, (list, tuple)):
            return "ListValue " + values(v)
        if isinstance(v, dict):
            items = ", ".join(
                "(" + value(k) + ", " + value(x) + ")" for k, x in v.items()
            )
            return "DictValue [" + items + "]"
        raise TypeError("unsupported value: " + repr(v))

    def values(items):
        return "[" + ", ".join(value(x) for x in items) + "]"

    result = "[" + ", ".join(L.int(x) for x in expected) + "]"
    return "check " + str(case) + " " + values(args[0]) + " " + result
