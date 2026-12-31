def render(case, args, expected) -> str:
    def interval(value):
        return "[2]int{" + ", ".join(L.int(x) for x in value) + "}"

    interval1, interval2 = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), interval(interval1), interval(interval2), L.str(expected)
    )
