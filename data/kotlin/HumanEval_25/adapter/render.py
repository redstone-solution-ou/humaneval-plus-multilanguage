def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.long(x) for x in expected)
    return f"check({L.int(case)}, {L.long(n)}, listOf<Long>({items}))"
