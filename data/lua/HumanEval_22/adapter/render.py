def render(case, args, expected) -> str:
    def encode(value):
        if value is None:
            return L.nil()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.float(value)
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, dict):
            return "{" + ", ".join(
                "[" + encode(k) + "] = " + encode(v) for k, v in value.items()
            ) + "}"
        if isinstance(value, (list, tuple)):
            return "{" + ", ".join(encode(v) for v in value) + "}"
        raise TypeError("unsupported value: %r" % (value,))

    return "check(%s, %s, %s)" % (L.int(case), encode(args[0]), encode(expected))
