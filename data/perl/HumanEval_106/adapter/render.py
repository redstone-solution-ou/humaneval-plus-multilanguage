def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.bigint(value) for value in expected)
    return "check(" + L.int(case) + ", " + L.int(n) + ", [" + items + "])"
