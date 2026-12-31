def render(case, args, expected):
    items = ", ".join(L.int(value) for value in expected)
    return f"check({L.int(case)}, {L.str(args[0])}, [{items}])"
