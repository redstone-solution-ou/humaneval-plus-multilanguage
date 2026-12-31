def render(case, args, expected) -> str:
    numbers, threshold = args
    items = L.row([L.float(x) for x in numbers])
    return f"check({L.num(case)}, {items}, {L.float(threshold)}, {L.bool(expected)})"
