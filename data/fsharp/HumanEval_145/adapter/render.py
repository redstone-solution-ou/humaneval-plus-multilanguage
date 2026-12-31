def render(case, args, expected) -> str:
    nums = L.list([L.int64(x) for x in args[0]])
    want = L.list([L.int64(x) for x in expected])
    return f"check {L.int(case)} {nums} {want}"
