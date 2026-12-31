def render(case, args, expected) -> str:
    numbers = L.list([L.int(x) for x in args[0]])
    result = L.list([L.int(x) for x in expected])
    return f"check {L.int(case)} {numbers} {result}"
