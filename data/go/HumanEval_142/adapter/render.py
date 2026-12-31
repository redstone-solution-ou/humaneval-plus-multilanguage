def render(case, args, expected) -> str:
    lst = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {lst}, {L.str(str(int(expected)))})"
