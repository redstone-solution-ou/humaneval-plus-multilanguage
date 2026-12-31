def render(case, args, expected):
    nums = "[]float64{" + ", ".join(L.float(x) for x in args[0]) + "}"
    return "check(t, " + L.int(case) + ", " + nums + ", " + L.float(expected) + ")"
