def render(case, args, expected):
    def opt(value):
        return L.none() if value is None else "Some(" + L.int(value) + ")"

    lst = "&[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = "(" + ", ".join(opt(x) for x in expected) + ")"
    return f"check({case}, {lst}, {result})"
