def render(case, args, expected) -> str:
    nums = "[" + "; ".join(L.int64(x) for x in args[0]) + "]"
    return f"check {case} {nums} ({L.int64(expected)})"
