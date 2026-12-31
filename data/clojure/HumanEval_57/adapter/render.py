def render(case, args, expected):
    def num(v):
        if isinstance(v, float):
            return L.double(v)
        return L.int(int(v))

    items = " ".join(num(v) for v in args[0])
    return "(check " + str(case) + " [" + items + "] " + L.bool(expected) + ")"
