def render(case, args, expected) -> str:
    arr = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"check(t, {case}, {arr}, {L.int(expected)})"
