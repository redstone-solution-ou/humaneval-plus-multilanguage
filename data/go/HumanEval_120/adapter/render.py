def render(case, args, expected):
    def ints(values):
        return "[]int{" + ", ".join(L.int(v) for v in values) + "}"

    arr, k = args
    return "check(t, " + ", ".join([L.int(case), ints(arr), L.int(k), ints(expected)]) + ")"
