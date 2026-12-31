def render(case, args, expected) -> str:
    n = L.i128(args[0])
    items = ", ".join(L.i128(x) for x in expected)
    return f"check({case}, {n}, &[{items}])"
