def render(case, args, expected) -> str:
    n = L.int64(args[0])
    result = "(" + ", ".join(L.int64(x) for x in expected) + ")"
    return f"check {case} ({n}) {result}"
