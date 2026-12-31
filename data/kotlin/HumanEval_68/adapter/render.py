def render(case, args, expected):
    def longs(values):
        return "listOf<Long>(" + ", ".join(L.long(v) for v in values) + ")"

    return "check(" + str(case) + ", " + longs(args[0]) + ", " + longs(expected) + ")"
