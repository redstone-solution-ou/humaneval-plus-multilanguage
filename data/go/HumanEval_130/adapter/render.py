def render(case, args, expected):
    items = ", ".join(L.float(x) for x in expected)
    return "check(t, %s, %s, []float64{%s})" % (L.int(case), L.int(args[0]), items)
