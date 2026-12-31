def render(case, args, expected):
    n = args[0]
    items = ", ".join(L.long(x) for x in expected)
    return f"check({case}, {L.long(n)}, listOf<Long>({items}))"
