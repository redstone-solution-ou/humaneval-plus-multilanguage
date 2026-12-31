def render(case, args, expected):
    items = ", ".join(L.int(v) for v in args[0])
    return f"check {case} [{items}] {L.bool(expected)}"
