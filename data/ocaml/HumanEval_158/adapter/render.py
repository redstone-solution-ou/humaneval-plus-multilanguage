def render(case, args, expected):
    words = L.list([L.str(w) for w in args[0]])
    return f"check {case} {words} {L.str(expected)}"
