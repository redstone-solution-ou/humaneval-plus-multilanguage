def render(case, args, expected):
    arr = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    exp = "[]string{" + ", ".join(L.str(x) for x in expected) + "}"
    return "check(t, " + str(case) + ", " + arr + ", " + exp + ")"
