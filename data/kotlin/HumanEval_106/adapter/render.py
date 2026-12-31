def render(case, args, expected):
    items = ", ".join(L.bigint(x) for x in expected)
    return f"check({L.int(case)}, {L.long(args[0])}, listOf({items}))"
