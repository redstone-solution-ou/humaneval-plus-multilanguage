def render(case, args, expected):
    a, h = args
    return "test_check({}, {}, {}, {})".format(
        case,
        L.double(float(a)),
        L.double(float(h)),
        L.double(float(expected)),
    )
