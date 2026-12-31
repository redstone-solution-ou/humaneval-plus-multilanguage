def render(case, args, expected) -> str:
    def pair(interval):
        return "(" + ", ".join(L.long(x) for x in interval) + ")"

    interval1, interval2 = args
    return f"Check({L.int(case)}, {pair(interval1)}, {pair(interval2)}, {L.str(expected)})"
