def render(case, args, expected) -> str:
    def longs(values):
        return "List[Long](" + ", ".join(L.long(v) for v in values) + ")"

    return "check(" + ", ".join([L.int(case), longs(args[0]), longs(expected)]) + ")"
