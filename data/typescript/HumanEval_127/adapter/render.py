def render(case, args, expected):
    def interval(value):
        return "[" + ", ".join(L.int(x) for x in value) + "]"

    interval1, interval2 = args
    return "check(" + ", ".join([
        L.int(case),
        interval(interval1),
        interval(interval2),
        L.str(expected),
    ]) + ")"
