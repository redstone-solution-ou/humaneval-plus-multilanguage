def render(case, args, expected):
    def pair(p):
        return "(" + ", ".join(L.int(x) for x in p) + ")"

    interval1, interval2 = args
    return "check " + str(case) + " " + pair(interval1) + " " + pair(interval2) + " " + L.str(expected)
