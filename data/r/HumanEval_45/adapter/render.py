def render(case, args, expected) -> str:
    a, h = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.float(a),
        L.float(h),
        L.float(expected),
    )
