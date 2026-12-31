def render(case, args, expected) -> str:
    items = "; ".join(L.int64(v) for v in expected)
    return f"check {L.int(case)} {L.str(args[0])} [{items}]"
