def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    items = ", ".join(L.int(value) for value in expected)
    return f"check({case}, {paren_string}, [{items}])"
