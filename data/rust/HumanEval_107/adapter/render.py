def render(case, args, expected):
    n = L.int(args[0])
    even = L.int(expected[0])
    odd = L.int(expected[1])
    return f"check({case}, {n}, ({even}, {odd}))"
