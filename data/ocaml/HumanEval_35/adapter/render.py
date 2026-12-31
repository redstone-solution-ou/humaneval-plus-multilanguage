def render(case, args, expected) -> str:
    items = L.list([L.float(float(x)) for x in args[0]])
    return f"check {case} {items} ({L.float(float(expected))})"
