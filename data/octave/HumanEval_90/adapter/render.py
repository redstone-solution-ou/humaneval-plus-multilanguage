def render(case, args, expected) -> str:
    lst = L.row([L.num(x) for x in args[0]])
    want = L.empty() if expected is None else L.num(expected)
    return f"check({case}, {lst}, {want})"
