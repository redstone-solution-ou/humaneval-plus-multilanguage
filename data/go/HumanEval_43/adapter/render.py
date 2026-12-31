def render(case, args, expected):
    nums = "[]int{" + ", ".join(L.int(int(x)) for x in args[0]) + "}"
    return "check(t, " + str(case) + ", " + nums + ", " + L.bool(expected) + ")"
