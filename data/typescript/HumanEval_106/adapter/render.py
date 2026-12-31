def render(case, args, expected) -> str:
    items = ", ".join(L.bigint(value) for value in expected)
    return f"check({L.int(case)}, {L.int(args[0])}, [{items}])"
