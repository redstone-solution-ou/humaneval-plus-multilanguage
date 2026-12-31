def render(case, args, expected):
    a, h = args
    return "(check {} {} {} {})".format(
        L.int(case),
        L.double(float(a)),
        L.double(float(h)),
        L.double(float(expected)),
    )
