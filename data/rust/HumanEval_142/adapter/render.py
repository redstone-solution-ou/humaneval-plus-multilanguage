def render(case, args, expected) -> str:
    items = ", ".join(L.int(x) for x in args[0])
    return f"check({case}, &[{items}], {L.i128(expected)})"
