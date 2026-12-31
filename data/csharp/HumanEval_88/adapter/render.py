def render(case, args, expected) -> str:
    def longs(values):
        return "new long[] { " + ", ".join(L.long(v) for v in values) + " }"

    return "Check(" + L.int(case) + ", " + longs(args[0]) + ", " + longs(expected) + ")"
