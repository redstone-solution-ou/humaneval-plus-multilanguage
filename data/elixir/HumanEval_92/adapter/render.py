def render(case, args, expected):
    def num(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(v)

    x, y, z = args
    return "check(" + ", ".join(
        [L.int(case), num(x), num(y), num(z), L.bool(expected)]
    ) + ")"
