def render(case, args, expected) -> str:
    xs = ", ".join(L.float(v) for v in args[0])
    return "check(t, " + L.int(case) + ", []float64{" + xs + "}, " + L.float(expected) + ")"
