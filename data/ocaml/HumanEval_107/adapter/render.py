def render(case, args, expected):
    pair = "(" + ", ".join(L.int(x) for x in expected) + ")"
    return f"check {L.int(case)} {L.int(args[0])} {pair}"
