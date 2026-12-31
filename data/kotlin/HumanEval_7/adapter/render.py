def render(case, args, expected):
    def strings(values):
        return "listOf<String>(" + ", ".join(L.str(v) for v in values) + ")"

    items, substring = args
    return "check(" + ", ".join([
        L.int(case),
        strings(items),
        L.str(substring),
        strings(expected),
    ]) + ")"
