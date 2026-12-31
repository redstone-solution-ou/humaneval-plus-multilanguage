def render(case, args, expected) -> str:
    names = L.cell([L.str(k) for k in expected.keys()])
    counts = L.row([L.num(v) for v in expected.values()])
    return f"check({case}, {L.str(args[0])}, {names}, {counts})"
