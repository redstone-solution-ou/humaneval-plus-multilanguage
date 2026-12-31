def render(case, args, expected) -> str:
    n = L.bigint(args[0])
    items = ", ".join(L.bigint(value) for value in expected)
    return f"check({case}, {n}, [{items}])"
