def render(case, args, expected):
    def term(value):
        if value is None:
            return L.atom("undefined")
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.float(value)
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, list):
            return "[" + ", ".join(term(v) for v in value) + "]"
        if isinstance(value, tuple):
            return "{" + ", ".join(term(v) for v in value) + "}"
        if isinstance(value, dict):
            return "#{" + ", ".join(term(k) + " => " + term(v) for k, v in value.items()) + "}"
        raise TypeError("unsupported value: %r" % (value,))

    return "check(%s, %s, %s)" % (L.int(case), term(args[0]), L.bool(expected))
