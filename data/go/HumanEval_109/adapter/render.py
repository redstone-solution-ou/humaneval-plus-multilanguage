def render(case, args, expected) -> str:
    arr = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {arr}, {L.bool(expected)})"
