def render(case, args, expected) -> str:
    s = L.str(args[0])
    words = L.list([L.str(word) for word in expected])
    return f"check {L.int(case)} {s} {words}"
