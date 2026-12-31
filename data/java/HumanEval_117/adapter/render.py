def render(case, args, expected) -> str:
    s, n = args
    items = ", ".join(L.str(word) for word in expected)
    return f"check({L.int(case)}, {L.str(s)}, {L.long(n)}, List.of({items}))"
