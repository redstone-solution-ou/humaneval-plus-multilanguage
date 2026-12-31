def render(case, args, expected) -> str:
    def lit(v):
        if v is None:
            return L.nil()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(lit(x) for x in v) + "]"
        if isinstance(v, dict):
            return "{" + ", ".join(lit(k) + " => " + lit(x) for k, x in v.items()) + "}"
        raise TypeError("unsupported value type: " + type(v).__name__)

    return "check(" + ", ".join([L.int(case), lit(args[0]), lit(expected)]) + ")"
