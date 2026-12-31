def render(case, args, expected) -> str:
    items = ", ".join(L.double(x) for x in args[0])
    return f"check {case} [{items}] ({L.double(expected)})"
