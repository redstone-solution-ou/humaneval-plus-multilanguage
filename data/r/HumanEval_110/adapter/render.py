def render(case, args, expected):
    def vec(values):
        if not values:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(v) for v in values) + ")"

    lst1, lst2 = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        vec(lst1),
        vec(lst2),
        L.str(expected),
    )
