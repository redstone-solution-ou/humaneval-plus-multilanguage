def render(case, args, expected):
    operations = "[" + "; ".join(L.int64(x) for x in args[0]) + "]"
    return f"check {case} {operations} {L.bool(expected)}"
