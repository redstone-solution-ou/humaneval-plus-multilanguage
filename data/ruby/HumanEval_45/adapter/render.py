def render(case, args, expected) -> str:
    base, height = args
    return "check({}, {}, {}, {})".format(
        L.int(case),
        L.float(float(base)),
        L.float(float(height)),
        L.float(float(expected)),
    )
