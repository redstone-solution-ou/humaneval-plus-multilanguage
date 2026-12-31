def render(case, args, expected):
    def longs(values):
        return "List.of(" + ", ".join(L.long(v) for v in values) + ")"

    numbers, delimiter = args
    return "check(" + ", ".join([
        L.int(case),
        longs(numbers),
        L.long(delimiter),
        longs(expected),
    ]) + ")"
