def render(case, args, expected):
    def vec(items):
        if not items:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(x) for x in items) + ")"

    interval1, interval2 = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        vec(interval1),
        vec(interval2),
        L.str(expected),
    )
