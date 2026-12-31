def render(case, args, expected):
    items = args[0]
    # Booleans mixed with numbers are the integers 0 and 1, as in Python.
    all_bools = all(isinstance(v, bool) for v in items)

    def scalar(v):
        if isinstance(v, bool):
            return L.bool(v) if all_bools else L.int(int(v))
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    def lst(values):
        return "[" + ", ".join(scalar(v) for v in values) + "]"

    return "check(%s, %s, %s)" % (L.int(case), lst(items), lst(expected))
