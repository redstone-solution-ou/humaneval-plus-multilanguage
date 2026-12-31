def render(case, args, expected):
    n = L.num(args[0])
    factors = L.row([L.num(x) for x in expected])
    return f"check({case}, {n}, {factors})"
