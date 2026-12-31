def render(case, args, expected) -> str:
    def lit(value):
        if value is None:
            return L.nil()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.double(value)
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, (list, tuple)):
            return "[" + " ".join(lit(item) for item in value) + "]"
        raise TypeError("unsupported value: %r" % (value,))

    parts = [str(case)] + [lit(arg) for arg in args] + [lit(expected)]
    return "(check " + " ".join(parts) + ")"
