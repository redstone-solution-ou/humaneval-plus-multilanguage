def render(case, args, expected) -> str:
    a, b = args
    items = ", ".join(L.long(x) for x in expected)
    return f"check({case}, {L.long(a)}, {L.long(b)}, List.of({items}))"
