def render(case, args, expected) -> str:
    string = L.str(args[0])
    items = L.vector("String", [L.str(item) for item in expected])
    return f"check({case}, {string}, {items})"
