def render(case, args, expected):
    a, h = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.float(a),
        L.float(h),
        L.float(expected),
    )
