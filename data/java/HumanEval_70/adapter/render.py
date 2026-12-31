def render(case, args, expected) -> str:
    def longs(values):
        return "List.of(" + ", ".join(L.long(v) for v in values) + ")"

    return "check(" + L.int(case) + ", " + longs(args[0]) + ", " + longs(expected) + ")"
