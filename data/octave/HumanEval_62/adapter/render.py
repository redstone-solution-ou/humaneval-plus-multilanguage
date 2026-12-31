def render(case, args, expected) -> str:
    xs = L.row([L.float(x) for x in args[0]])
    want = L.row([L.float(x) for x in expected])
    return f"check({L.num(case)}, {xs}, {want})"
