def render(case, args, expected) -> str:
    items = ", ".join(L.double(float(x)) for x in args[0])
    return f"check({L.int(case)}, [{items}], {L.double(float(expected))})"
