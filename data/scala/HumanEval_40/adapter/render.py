def render(case, args, expected) -> str:
    items = ", ".join(L.long(x) for x in args[0])
    return f"check({L.int(case)}, List({items}), {L.bool(expected)})"
