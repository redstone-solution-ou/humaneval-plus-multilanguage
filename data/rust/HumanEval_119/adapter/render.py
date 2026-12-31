def render(case, args, expected) -> str:
    items = ", ".join(L.str(s) for s in args[0])
    return f"check({case}, &[{items}], {L.str(expected)})"
