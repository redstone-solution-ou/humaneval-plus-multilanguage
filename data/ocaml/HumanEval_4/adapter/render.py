def render(case, args, expected) -> str:
    numbers = L.list([L.float(x) for x in args[0]])
    return f"check {case} {numbers} ({L.float(expected)})"
