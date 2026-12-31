def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.bigint(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(value(x) for x in v) + "]"
        if isinstance(v, dict):
            if not v:
                return "{}"
            if all(isinstance(k, str) for k in v):
                return "{ " + ", ".join("[" + L.str(k) + "]: " + value(x) for k, x in v.items()) + " }"
            return "new Map<unknown, unknown>([" + ", ".join(
                "[" + value(k) + ", " + value(x) + "]" for k, x in v.items()
            ) + "])"
        raise TypeError("unsupported value: " + repr(v))

    items = "[" + ", ".join(L.bigint(x) for x in expected) + "]"
    return "check(" + L.int(case) + ", " + value(args[0]) + ", " + items + ")"
