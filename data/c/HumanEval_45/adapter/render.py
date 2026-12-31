def render(case, args, expected) -> str:
    a, h = args
    return "test_check(%d, %s, %s, %s)" % (
        case,
        L.double(float(a)),
        L.double(float(h)),
        L.double(float(expected)),
    )
