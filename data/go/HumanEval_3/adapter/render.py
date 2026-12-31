def render(case, args, expected) -> str:
    operations = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"check(t, {case}, {operations}, {L.bool(expected)})"
