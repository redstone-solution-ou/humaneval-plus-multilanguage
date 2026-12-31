def render(case, args, expected) -> str:
    def strings(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    lst1, lst2 = args
    return "check(" + ", ".join([
        L.int(case),
        strings(lst1),
        strings(lst2),
        strings(expected),
    ]) + ")"
