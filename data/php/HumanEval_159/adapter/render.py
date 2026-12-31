def render(case, args, expected):
    number, need, remaining = args
    items = ", ".join(L.int(v) for v in expected)
    return "test_check(%s, %s, %s, %s, [%s])" % (
        L.int(case),
        L.int(number),
        L.int(need),
        L.int(remaining),
        items,
    )
