def render(case, args, expected) -> str:
    side, height = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.double(float(side)),
        L.double(float(height)),
        L.double(float(expected)),
    )
