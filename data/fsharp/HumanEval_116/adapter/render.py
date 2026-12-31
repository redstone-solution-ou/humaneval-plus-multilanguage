def render(case, args, expected) -> str:
    arr = L.list([L.int64(x) for x in args[0]])
    exp = L.list([L.int64(x) for x in expected])
    return f"check {L.int(case)} {arr} {exp}"
