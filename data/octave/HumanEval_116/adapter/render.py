def render(case, args, expected) -> str:
    arr = L.row([L.num(x) for x in args[0]])
    want = L.row([L.num(x) for x in expected])
    return f"check({L.num(case)}, {arr}, {want})"
