def render(case, args, expected):
    items = args[0]
    # In a list that mixes booleans and numbers, a bool is the integer 0 or 1.
    bools_as_ints = (
        any(isinstance(x, bool) for x in items)
        and not all(isinstance(x, bool) for x in items)
    )

    def value(v):
        if v is None:
            return L.nil()
        if isinstance(v, bool):
            return L.int(int(v)) if bools_as_ints else L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "[" + " ".join(value(x) for x in v) + "]"
        raise TypeError("unsupported value: %r" % (v,))

    return "(check %d %s %s)" % (case, value(items), value(expected))
