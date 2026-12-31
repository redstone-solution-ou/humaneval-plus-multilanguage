def render(case, args, expected):
    l, threshold = args
    items = ", ".join(L.float(float(x)) for x in l)
    return "check(t, {}, []float64{{{}}}, {}, {})".format(
        L.int(case), items, L.float(float(threshold)), L.bool(expected)
    )
