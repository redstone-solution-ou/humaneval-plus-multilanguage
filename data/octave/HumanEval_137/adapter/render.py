def render(case, args, expected) -> str:
    def enc(value):
        if value is None:
            return L.empty()
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    a, b = args
    return "check(%s, %s, %s, %s)" % (L.num(case), enc(a), enc(b), enc(expected))
