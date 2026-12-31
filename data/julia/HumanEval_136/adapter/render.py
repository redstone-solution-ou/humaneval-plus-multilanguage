def render(case, args, expected):
    def opt(value):
        return L.nothing() if value is None else L.int(value)

    lst = L.vector("Int64", [L.int(x) for x in args[0]])
    exp = "(" + ", ".join(opt(x) for x in expected) + ")"
    return f"check({case}, {lst}, {exp})"
