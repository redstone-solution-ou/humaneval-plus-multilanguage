def render(case, args, expected):
    def opt(value):
        return L.none() if value is None else "(" + L.some(L.int(value)) + ")"

    lst = L.list([L.int(x) for x in args[0]])
    a, b = expected
    return f"check {case} ({lst}) ({opt(a)}, {opt(b)})"
