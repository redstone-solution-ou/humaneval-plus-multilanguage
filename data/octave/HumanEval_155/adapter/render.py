def render(case, args, expected) -> str:
    num = L.num(args[0])
    counts = L.row([L.num(item) for item in expected])
    return f"check({L.num(case)}, {num}, {counts})"
