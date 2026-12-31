def render(case, args, expected):
    def pair(p):
        return "(" + ", ".join(L.long(x) for x in p) + ")"
    interval1, interval2 = args
    return "check(" + ", ".join([
        L.int(case),
        pair(interval1),
        pair(interval2),
        L.str(expected),
    ]) + ")"
