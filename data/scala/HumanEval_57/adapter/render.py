def render(case, args, expected) -> str:
    items = ", ".join(L.long(v) for v in args[0])
    return f"check({L.int(case)}, List({items}), {L.bool(expected)})"
