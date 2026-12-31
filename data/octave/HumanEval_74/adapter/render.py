def render(case, args, expected) -> str:
    def strings(items):
        return L.cell([L.str(s) for s in items])

    lst1, lst2 = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        strings(lst1),
        strings(lst2),
        strings(expected),
    )
