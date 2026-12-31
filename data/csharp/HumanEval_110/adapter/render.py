def render(case, args, expected) -> str:
    def longs(values):
        return "new List<long> { " + ", ".join(L.long(v) for v in values) + " }"

    lst1, lst2 = args
    return "Test.Check(%s, %s, %s, %s)" % (
        L.int(case),
        longs(lst1),
        longs(lst2),
        L.str(expected),
    )
