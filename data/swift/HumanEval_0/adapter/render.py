def render(case, args, expected):
    numbers, threshold = args
    items = ", ".join(L.double(x) for x in numbers)
    return "check(%s, [%s], %s, %s)" % (
        L.int(case),
        items,
        L.double(threshold),
        L.bool(expected),
    )
