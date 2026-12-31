def render(case, args, expected) -> str:
    items = ", ".join(L.int(x) for x in expected)
    return f"check({case}, {L.str(args[0])}, vec![{items}])"
