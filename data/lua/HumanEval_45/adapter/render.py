def render(case, args, expected) -> str:
    a, h = args
    return "check({}, {}, {}, {})".format(
        L.int(case),
        L.float(float(a)),
        L.float(float(h)),
        L.float(float(expected)),
    )
