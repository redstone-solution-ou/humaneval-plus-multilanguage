def render(case, args, expected):
    items = ", ".join(L.long(x) for x in expected)
    return f"check({case}, {L.str(args[0])}, List.of({items}))"
