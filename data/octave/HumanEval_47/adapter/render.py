def render(case, args, expected) -> str:
    items = L.row([L.float(x) for x in args[0]])
    return f"check({L.num(case)}, {items}, {L.float(expected)})"
