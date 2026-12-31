def render(case, args, expected) -> str:
    n = L.num(args[0])
    items = L.row([L.num(value) for value in expected])
    return f"check({case}, {n}, {items})"
