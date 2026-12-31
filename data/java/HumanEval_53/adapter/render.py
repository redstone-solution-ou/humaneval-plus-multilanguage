def render(case, args, expected) -> str:
    x, y = args
    # int() writes a Python bool as the integer 0 or 1
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.bigint(int(x)),
        L.bigint(int(y)),
        L.bigint(int(expected)),
    )
