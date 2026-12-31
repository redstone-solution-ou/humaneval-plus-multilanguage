def render(case, args, expected) -> str:
    def longs(values):
        # A mutable list, so that a solution may sort its argument in place.
        return "new ArrayList<Long>(List.<Long>of(" + ", ".join(L.long(v) for v in values) + "))"

    return "check(" + L.int(case) + ", " + longs(args[0]) + ", " + longs(expected) + ")"
