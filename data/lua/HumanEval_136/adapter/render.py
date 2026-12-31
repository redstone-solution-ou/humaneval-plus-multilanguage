def render(case, args, expected) -> str:
    def opt(value):
        return L.nil() if value is None else L.int(value)

    lst = "{" + ", ".join(L.int(x) for x in args[0]) + "}"
    a, b = expected
    return f"check({L.int(case)}, {lst}, {opt(a)}, {opt(b)})"
