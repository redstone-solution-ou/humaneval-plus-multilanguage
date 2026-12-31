def render(case, args, expected) -> str:
    items = args[0]
    # In a list that mixes bools and numbers, a bool is the integer 0 or 1.
    bool_as_int = any(
        isinstance(x, (int, float)) and not isinstance(x, bool) for x in items
    )

    def enc(v):
        if v is None:
            return L.nil()
        if isinstance(v, bool):
            return L.int(int(v)) if bool_as_int else L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(enc(x) for x in v) + "]"
        raise TypeError("unsupported value: %r" % (v,))

    return "check(%s, %s, %s)" % (L.int(case), enc(items), enc(expected))
