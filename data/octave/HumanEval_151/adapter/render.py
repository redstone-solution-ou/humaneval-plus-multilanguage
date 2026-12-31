def render(case, args, expected) -> str:
    (lst,) = args
    items = L.row([L.num(v) for v in lst])
    return f"check({L.num(case)}, {items}, {L.num(expected)})"
