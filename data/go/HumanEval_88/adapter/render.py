def render(case, args, expected) -> str:
    def ints(values):
        return "[]int{" + ", ".join(L.int(int(v)) for v in values) + "}"

    return f"check(t, {case}, {ints(args[0])}, {ints(expected)})"
