def render(case, args, expected) -> str:
    nodes = L.list([L.int64(x) for x in args[0]])
    result = L.list([L.int64(x) for x in expected])
    return f"check {case} {nodes} {result}"
