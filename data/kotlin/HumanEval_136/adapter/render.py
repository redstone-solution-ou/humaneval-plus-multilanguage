def render(case, args, expected):
    def opt(value):
        return L.null() if value is None else L.long(value)

    numbers = "listOf<Long>(" + ", ".join(L.long(x) for x in args[0]) + ")"
    pair = "Pair<Long?, Long?>(" + opt(expected[0]) + ", " + opt(expected[1]) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + pair + ")"
