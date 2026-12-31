def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return "null"
        if isinstance(v, bool):
            return "box (" + L.bool(v) + ")"
        if isinstance(v, int):
            return "box (" + L.int64(v) + ")"
        if isinstance(v, float):
            return "box (" + L.float(v) + ")"
        if isinstance(v, str):
            return "box (" + L.str(v) + ")"
        raise TypeError("unsupported value type: " + type(v).__name__)

    items = ["(" + L.str(k) + ", " + value(v) + ")" for k, v in args[0].items()]
    return "check " + L.int(case) + " (Map.ofList " + L.list(items) + ") " + L.bool(bool(expected))
