def render(case, args, expected) -> str:
    items = ", ".join(L.int(x) for x in args[0])
    return f"check({L.int(case)}, [{items}], {L.bool(expected)})"
