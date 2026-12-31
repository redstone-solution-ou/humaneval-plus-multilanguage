def render(case, args, expected) -> str:
    numbers, threshold = args
    items = ", ".join(L.float(x) for x in numbers)
    return "check(t, %s, []float64{%s}, %s, %s)" % (
        L.int(case),
        items,
        L.float(threshold),
        L.bool(expected),
    )
