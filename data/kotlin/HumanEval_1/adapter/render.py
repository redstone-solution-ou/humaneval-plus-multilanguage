def render(case, args, expected):
    items = ", ".join(L.str(s) for s in expected)
    return f"check({case}, {L.str(args[0])}, listOf({items}))"
