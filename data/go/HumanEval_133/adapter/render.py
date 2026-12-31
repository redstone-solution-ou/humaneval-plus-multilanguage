def render(case, args, expected):
    lst = "[]float64{" + ", ".join(L.float(x) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {lst}, {L.int(expected)})"
