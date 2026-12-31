def render(case, args, expected) -> str:
    (n,) = args
    items = ", ".join(L.bigint(value) for value in expected)
    return f"check({case}, {L.int(n)}, [{items}])"
