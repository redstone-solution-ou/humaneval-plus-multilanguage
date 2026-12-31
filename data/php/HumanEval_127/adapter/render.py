def render(case, args, expected) -> str:
    def pair(items):
        return "[" + ", ".join(L.int(x) for x in items) + "]"

    interval1, interval2 = args
    return "test_check(" + ", ".join([
        L.int(case),
        pair(interval1),
        pair(interval2),
        L.str(expected),
    ]) + ")"
