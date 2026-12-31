def render(case, args, expected):
    def pair(interval):
        return "Pair(" + ", ".join(L.long(v) for v in interval) + ")"

    interval1, interval2 = args
    return "check(" + ", ".join([
        L.int(case),
        pair(interval1),
        pair(interval2),
        L.str(expected),
    ]) + ")"
