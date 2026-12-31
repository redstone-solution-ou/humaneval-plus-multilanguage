def render(case, args, expected) -> str:
    lst = "[" + "; ".join(L.int64(x) for x in args[0]) + "]"
    return f"check {case} {lst} {L.bool(expected)}"
