def render(case, args, expected) -> str:
    def interval(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    interval1, interval2 = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        interval(interval1),
        interval(interval2),
        L.str(expected),
    )
