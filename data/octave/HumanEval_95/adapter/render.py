def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, int):
            return L.num(value)
        if isinstance(value, float):
            return L.float(value)
        raise TypeError("unsupported value: %r" % (value,))

    d = args[0]
    map_keys = L.cell([L.str(k) for k in d.keys()])
    map_values = L.cell([scalar(v) for v in d.values()])
    return "check(%d, %s, %s, %s)" % (case, map_keys, map_values, L.bool(expected))
