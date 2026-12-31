def render(case, args, expected) -> str:
    nums = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {nums}, {L.int(expected)})"
