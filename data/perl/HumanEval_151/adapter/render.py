def render(case, args, expected):
    def number(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(int(v))

    items = ", ".join(number(v) for v in args[0])
    return "check(%d, [%s], %s)" % (case, items, L.int(int(expected)))
