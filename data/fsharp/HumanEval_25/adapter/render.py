def render(case, args, expected) -> str:
    n = args[0]
    items = "[" + "; ".join(L.int64(x) for x in expected) + "]"
    return f"check {L.int(case)} ({L.int64(n)}) {items}"
