def render(case, args, expected) -> str:
    n = L.bigint(args[0])
    items = ", ".join(L.bigint(x) for x in expected)
    return f"check({L.int(case)}, {n}, List({items}))"
