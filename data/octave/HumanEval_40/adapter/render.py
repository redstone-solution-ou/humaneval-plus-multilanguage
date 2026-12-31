def render(case, args, expected) -> str:
    items = L.row([L.num(int(x)) for x in args[0]])
    return f"check({case}, {items}, {L.bool(expected)})"
