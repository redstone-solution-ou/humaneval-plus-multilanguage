def render(case, args, expected) -> str:
    def pair(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    interval1, interval2 = args
    return f"check({L.int(case)}, {pair(interval1)}, {pair(interval2)}, {L.str(expected)})"
