def render(case, args, expected):
    nums = "[]int{" + ", ".join(L.int(n) for n in args[0]) + "}"
    return f"check(t, {case}, {nums}, {L.int(expected)})"
