def render(case, args, expected) -> str:
    def pair(value):
        return "{" + ", ".join(L.int(x) for x in value) + "}"

    interval1, interval2 = args
    return f"test_check({case}, {pair(interval1)}, {pair(interval2)}, {L.str(expected)})"
