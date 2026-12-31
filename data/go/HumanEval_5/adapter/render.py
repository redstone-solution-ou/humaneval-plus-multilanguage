def render(case, args, expected) -> str:
    def ints(values):
        return "[]int{" + ", ".join(L.int(v) for v in values) + "}"

    numbers, delimiter = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), ints(numbers), L.int(delimiter), ints(expected)
    )
