def render(case, args, expected) -> str:
    return f"check {case} ({L.int64(args[0])}) ({L.bigint(expected)})"
