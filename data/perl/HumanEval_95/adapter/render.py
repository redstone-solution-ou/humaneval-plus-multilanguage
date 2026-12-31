def render(case, args, expected):
    def scalar(value):
        if value is None:
            return L.undef()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.float(value)
        if isinstance(value, str):
            return L.str(value)
        raise TypeError("unsupported value: %r" % (value,))

    items = ", ".join(L.str(k) + " => " + scalar(v) for k, v in args[0].items())
    return "check(" + str(case) + ", {" + items + "}, " + L.bool(expected) + ")"
