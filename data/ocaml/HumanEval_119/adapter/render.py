def render(case, args, expected):
    pair = "(" + ", ".join(L.str(s) for s in args[0]) + ")"
    return f"check {case} {pair} {L.str(expected)}"
