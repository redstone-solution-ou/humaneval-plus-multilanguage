def render(case, args, expected):
    n = L.int(args[0])
    items = ", ".join(L.float(v) for v in expected)
    return f"check({case}, {n}, &[{items}])"
