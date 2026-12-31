def render(case, args, expected):
    items = ", ".join(L.int(v) for v in args[0])
    return "check(t, " + str(case) + ", []int{" + items + "}, " + L.bool(expected) + ")"
