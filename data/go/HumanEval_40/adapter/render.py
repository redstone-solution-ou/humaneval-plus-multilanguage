def render(case, args, expected) -> str:
    nums = "[]int{" + ", ".join(L.int(int(v)) for v in args[0]) + "}"
    return f"check(t, {L.int(case)}, {nums}, {L.bool(expected)})"
