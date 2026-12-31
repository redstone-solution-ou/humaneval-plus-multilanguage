def render(case, args, expected) -> str:
    words = args[0]
    items = ", ".join(L.str(w) for w in words)
    return f"check({case}, List.of({items}), {L.str(expected)})"
