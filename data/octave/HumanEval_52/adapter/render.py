def render(case, args, expected) -> str:
    l, t = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.row([L.float(x) for x in l]),
        L.num(t),
        L.bool(expected),
    )
