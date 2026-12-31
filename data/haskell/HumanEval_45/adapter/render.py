def render(case, args, expected):
    a, h = args
    return "check %s (%s) (%s) (%s)" % (
        L.int(case),
        L.double(a),
        L.double(h),
        L.double(expected),
    )
