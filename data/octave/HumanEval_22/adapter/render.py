def render(case, args, expected) -> str:
    def integer(v):
        if abs(v) <= 2 ** 53:
            return "int64(" + L.num(v) + ")"
        if not -(2 ** 63) <= v <= 2 ** 63 - 1:
            raise ValueError("%d is out of the range of int64" % v)
        # A literal is a double: the parts are exact doubles, and the int64
        # arithmetic joins them exactly, with no intermediate overflow.
        high, low = divmod(abs(v), 10 ** 9)
        if v < 0:
            return "(-int64(%d) * int64(1000000000) - int64(%d))" % (high, low)
        return "(int64(%d) * int64(1000000000) + int64(%d))" % (high, low)

    def key(k):
        if isinstance(k, str):
            return L.str(k)
        if isinstance(k, float):
            return L.float(k)
        return L.num(int(k))

    def value(v):
        if v is None:
            return L.empty()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return integer(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return L.cell([value(x) for x in v])
        if isinstance(v, dict):
            if not v:
                return "containers.Map()"
            keys = L.cell([key(k) for k in v.keys()])
            vals = L.cell([value(x) for x in v.values()])
            return "containers.Map(" + keys + ", " + vals + ", 'UniformValues', false)"
        raise TypeError("unsupported value: %r" % (v,))

    values = L.cell([value(x) for x in args[0]])
    wanted = L.row([integer(x) for x in expected])
    return "check(" + str(case) + ", " + values + ", " + wanted + ")"
