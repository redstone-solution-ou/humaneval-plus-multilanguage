def render(case, args, expected) -> str:
    a, h = args
    return "test_check(%s, %s, %s, %s)" % (
        L.int(case),
        L.float(float(a)),
        L.float(float(h)),
        L.float(float(expected)),
    )
