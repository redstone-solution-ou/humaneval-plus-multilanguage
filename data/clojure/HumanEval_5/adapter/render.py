def render(case, args, expected):
    def vector(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    numbers, delimiter = args
    return "(check {} {} {} {})".format(
        L.int(case), vector(numbers), L.int(delimiter), vector(expected)
    )
