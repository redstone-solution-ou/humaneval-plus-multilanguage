def render(case, args, expected) -> str:
    def value(v):
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.num(v)
        if isinstance(v, float):
            return L.float(v)
        return L.str(v)

    d = args[0]
    if d:
        values = ", ".join(value(v) for v in d.values())
        keys = ", ".join(L.str(k) for k in d.keys())
        rendered = "setNames(list(" + values + "), c(" + keys + "))"
    else:
        rendered = "list()"
    return "check(" + str(case) + ", " + rendered + ", " + L.bool(expected) + ")"
