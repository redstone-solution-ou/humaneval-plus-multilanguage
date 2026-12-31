def render(case, args, expected):
    def longs(values):
        return "List(" + ", ".join(L.long(v) for v in values) + ")"

    return "check(" + L.int(case) + ", " + longs(args[0]) + ", " + longs(expected) + ")"
