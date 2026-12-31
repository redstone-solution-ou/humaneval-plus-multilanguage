def render(case, args, expected):
    n = L.bigint(args[0])
    items = ", ".join(L.bigint(x) for x in expected)
    return f"check({case}, {n}, BigInt[{items}])"
