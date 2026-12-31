def render(case, args, expected):
    items = "; ".join(L.float(x) for x in args[0])
    return f"check {case} [{items}] ({L.float(expected)})"
