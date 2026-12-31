def render(case, args, expected):
    number, need, remaining = args
    total, left = expected
    return "check %s %s %s %s (%s, %s)" % (
        L.int(case),
        L.int(number),
        L.int(need),
        L.int(remaining),
        L.int(total),
        L.int(left),
    )
