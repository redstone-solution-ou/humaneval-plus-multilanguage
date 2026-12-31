def render(case, args, expected):
    def interval(pair):
        return "{" + ", ".join(L.int(v) for v in pair) + "}"

    return "check(" + ", ".join([
        L.int(case),
        interval(args[0]),
        interval(args[1]),
        L.str(expected),
    ]) + ")"
