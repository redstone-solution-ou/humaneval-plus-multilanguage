def render(case, args, expected):
    nums = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"check(t, {case}, {nums}, {L.bool(expected)})"
