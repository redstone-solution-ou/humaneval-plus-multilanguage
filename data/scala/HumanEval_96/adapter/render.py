def render(case, args, expected) -> str:
    items = ", ".join(L.long(v) for v in expected)
    return f"check({L.int(case)}, {L.long(args[0])}, List({items}))"
