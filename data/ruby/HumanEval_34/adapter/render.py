def render(case, args, expected) -> str:
    def lit(value):
        if isinstance(value, (list, tuple)):
            return "[" + ", ".join(lit(v) for v in value) + "]"
        if isinstance(value, bool):
            # The element type is an integer type, where a bool is 0 or 1.
            return L.int(int(value))
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.float(value)
        if isinstance(value, str):
            return L.str(value)
        raise TypeError("unsupported value: %r" % (value,))

    return "check(%s, %s, %s)" % (L.int(case), lit(args[0]), lit(expected))
