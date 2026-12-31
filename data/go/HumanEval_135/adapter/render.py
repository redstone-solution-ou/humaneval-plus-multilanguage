def render(case, args, expected):
    arr = "[]float64{" + ", ".join(L.float(x) for x in args[0]) + "}"
    return f"check(t, {case}, {arr}, {L.int(expected)})"
