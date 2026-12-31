def render(case, args, expected):
    def strings(items):
        return "List(" + ", ".join(L.str(item) for item in items) + ")"

    lst1, lst2 = args
    return "check(" + ", ".join([
        L.int(case),
        strings(lst1),
        strings(lst2),
        strings(expected),
    ]) + ")"
