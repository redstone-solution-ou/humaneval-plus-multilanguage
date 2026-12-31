def render(case, args, expected):
    num = L.bigint(args[0])
    items = ", ".join(L.int(value) for value in expected)
    return f"check({L.int(case)}, {num}, [{items}])"
