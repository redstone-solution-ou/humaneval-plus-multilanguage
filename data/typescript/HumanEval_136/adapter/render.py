def render(case, args, expected) -> str:
    def opt(value):
        return L.null() if value is None else L.int(value)

    lst = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    exp = "[" + ", ".join(opt(x) for x in expected) + "]"
    return f"check({L.int(case)}, {lst}, {exp})"
