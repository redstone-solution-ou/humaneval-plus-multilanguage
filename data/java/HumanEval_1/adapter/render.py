def render(case, args, expected) -> str:
    items = ", ".join(L.str(item) for item in expected)
    return f"check({case}, {L.str(args[0])}, List.of({items}))"
