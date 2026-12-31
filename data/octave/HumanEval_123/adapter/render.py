def render(case, args, expected) -> str:
    n = L.num(args[0])
    odds = L.row([L.num(x) for x in expected])
    return f"check({case}, {n}, {odds})"
