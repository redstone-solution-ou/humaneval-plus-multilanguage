def render(case, args, expected) -> str:
    x = L.row([L.num(v) for v in args[0]])
    want = L.row([L.num(v) for v in expected])
    return f"check({case}, {x}, {want})"
