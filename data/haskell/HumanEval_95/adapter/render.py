def render(case, args, expected):
    def value(v):
        if isinstance(v, bool):
            return "BoolValue (" + L.bool(v) + ")"
        if isinstance(v, int):
            return "IntValue (" + L.int(v) + ")"
        if isinstance(v, float):
            return "DoubleValue (" + L.double(v) + ")"
        if isinstance(v, str):
            return "StrValue (" + L.str(v) + ")"
        raise TypeError("unsupported value type: " + type(v).__name__)

    items = ", ".join("(" + L.str(k) + ", " + value(v) + ")" for k, v in args[0].items())
    return "check " + str(case) + " (Map.fromList [" + items + "]) " + L.bool(expected)
