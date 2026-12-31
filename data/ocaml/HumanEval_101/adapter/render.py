def render(case, args, expected):
    words = L.list([L.str(word) for word in expected])
    return f"check {case} {L.str(args[0])} {words}"
