def render(case, args, expected) -> str:
    def opt(value):
        return L.empty() if value is None else L.num(value)

    lst = L.row([L.num(x) for x in args[0]])
    a, b = expected
    return f"check({L.num(case)}, {lst}, {opt(a)}, {opt(b)})"
