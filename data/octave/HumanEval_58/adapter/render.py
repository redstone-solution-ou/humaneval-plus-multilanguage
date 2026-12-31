def render(case, args, expected) -> str:
    def vector(values):
        return L.row([L.num(v) for v in values])

    l1, l2 = args
    return "check(%d, %s, %s, %s)" % (case, vector(l1), vector(l2), vector(expected))
