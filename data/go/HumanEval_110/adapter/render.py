def render(case, args, expected) -> str:
    def ints(values):
        return "[]int{" + ", ".join(L.int(v) for v in values) + "}"

    lst1, lst2 = args
    return f"check(t, {case}, {ints(lst1)}, {ints(lst2)}, {L.str(expected)})"
