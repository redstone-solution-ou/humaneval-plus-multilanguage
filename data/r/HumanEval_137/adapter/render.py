def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, int):
            return L.num(v)
        return L.float(v)

    a, b = args
    return "check(%s, %s, %s, %s)" % (L.int(case), value(a), value(b), value(expected))
