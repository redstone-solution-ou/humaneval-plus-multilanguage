def render(case, args, expected) -> str:
    x, y = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.bigint(int(x)),
        L.bigint(int(y)),
        L.bigint(int(expected)),
    )
