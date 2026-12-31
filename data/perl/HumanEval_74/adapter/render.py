def render(case, args, expected) -> str:
    def strings(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    lst1, lst2 = args
    return "check({}, {}, {}, {})".format(
        L.int(case), strings(lst1), strings(lst2), strings(expected)
    )
