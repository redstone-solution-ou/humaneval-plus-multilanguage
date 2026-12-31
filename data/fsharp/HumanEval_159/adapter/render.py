def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.int64(v) for v in expected)
    return f"check {case} {L.int64(number)} {L.int64(need)} {L.int64(remaining)} ({items})"
