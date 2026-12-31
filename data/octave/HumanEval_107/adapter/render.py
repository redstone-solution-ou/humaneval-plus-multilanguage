def render(case, args, expected) -> str:
    n = L.num(args[0])
    counts = L.row([L.num(v) for v in expected])
    return f"check({L.num(case)}, {n}, {counts})"
