def render(case, args, expected):
    number, need, remaining = args
    items = ", ".join(L.num(x) for x in expected)
    want = "c(" + items + ")" if len(expected) > 0 else "numeric(0)"
    return "check({}, {}, {}, {}, {})".format(
        L.int(case), L.num(number), L.num(need), L.num(remaining), want
    )
