def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return "Null"
        if isinstance(v, bool):
            return "Bool (" + L.bool(v) + ")"
        if isinstance(v, int):
            return "Int (" + L.int64(v) + ")"
        if isinstance(v, float):
            return "Float (" + L.float(v) + ")"
        if isinstance(v, str):
            return "String (" + L.str(v) + ")"
        if isinstance(v, (list, tuple)):
            return "List [" + "; ".join(value(x) for x in v) + "]"
        if isinstance(v, dict):
            return "Dict [" + "; ".join(
                "(" + value(k) + ", " + value(x) + ")" for k, x in v.items()
            ) + "]"
        raise TypeError("unsupported value: " + repr(v))

    values = "[" + "; ".join(value(v) for v in args[0]) + "]"
    result = "[" + "; ".join(L.int64(x) for x in expected) + "]"
    return "check " + L.int(case) + " " + values + " " + result
