def render(case, args, expected) -> str:
    def pair(interval):
        return "(" + ", ".join(L.int(v) for v in interval) + ")"

    interval1, interval2 = args
    return f"check({L.int(case)}, {pair(interval1)}, {pair(interval2)}, {L.str(expected)})"
