def render(case, args, expected):
    def ints(values):
        return "[]int{" + ", ".join(L.int(v) for v in values) + "}"

    return "check(t, " + L.int(case) + ", " + ints(args[0]) + ", " + ints(expected) + ")"
