def render(case, args, expected) -> str:
    n = L.int64(args[0])
    items = L.list([L.bigint(x) for x in expected])
    return f"check {case} {n} {items}"
