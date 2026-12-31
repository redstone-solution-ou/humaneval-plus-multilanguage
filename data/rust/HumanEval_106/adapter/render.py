def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = ", ".join(L.i128(value) for value in expected)
    return f"check({case}, {n}, vec![{items}])"
