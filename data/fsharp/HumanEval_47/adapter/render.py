def render(case, args, expected) -> str:
    values = L.list([L.float(float(x)) for x in args[0]])
    return f"check {case} ({values}) ({L.float(float(expected))})"
