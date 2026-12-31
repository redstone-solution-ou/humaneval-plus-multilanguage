def render(case, args, expected):
    def interval(value):
        start, end = value
        return "new Solution.Interval(" + L.long(start) + ", " + L.long(end) + ")"

    return "check(" + ", ".join([
        L.int(case),
        interval(args[0]),
        interval(args[1]),
        L.str(expected),
    ]) + ")"
