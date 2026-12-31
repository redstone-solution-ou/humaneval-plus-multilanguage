def render(case, args, expected) -> str:
    def value(v):
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        return L.float(v)

    def key(k):
        # A plain "__proto__" key in a literal would set the prototype.
        return "[" + L.str(k) + "]" if k == "__proto__" else L.str(k)

    items = ", ".join(key(k) + ": " + value(v) for k, v in args[0].items())
    return "check(" + L.int(case) + ", {" + items + "}, " + L.bool(expected) + ")"
