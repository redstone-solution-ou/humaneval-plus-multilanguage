def render(case, args, expected) -> str:
    def ints(values):
        return "[]int{" + ", ".join(L.int(v) for v in values) + "}"

    l1, l2 = args
    return f"check(t, {L.int(case)}, {ints(l1)}, {ints(l2)}, {ints(expected)})"
