def render(case, args, expected):
    paren_string = L.str(args[0])
    items = ", ".join(L.str(item) for item in expected)
    return f"check({case}, {paren_string}, &[{items}])"
