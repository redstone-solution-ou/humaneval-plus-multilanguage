def render(case, args, expected) -> str:
    nums = L.list([L.int(x) for x in args[0]])
    want = L.list([L.int(x) for x in expected])
    return f"check {case} {nums} {want}"
