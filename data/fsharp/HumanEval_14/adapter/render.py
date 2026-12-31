def render(case, args, expected) -> str:
    text = L.str(args[0])
    items = L.list([L.str(item) for item in expected])
    return f"check {case} {text} {items}"
