def render(case, args, expected) -> str:
    n = L.num(args[0])
    want = L.row([L.float(x) for x in expected])
    return f"check({case}, {n}, {want})"
