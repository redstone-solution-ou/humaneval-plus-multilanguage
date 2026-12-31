def render(case, args, expected) -> str:
    n = L.num(args[0])
    want = L.row([L.num(x) for x in expected])
    return f"check({L.num(case)}, {n}, {want})"
