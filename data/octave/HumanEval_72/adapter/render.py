def render(case, args, expected):
    q, w = args
    items = [L.float(x) if isinstance(x, float) else L.num(x) for x in q]
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.row(items),
        L.num(w),
        L.bool(expected),
    )
