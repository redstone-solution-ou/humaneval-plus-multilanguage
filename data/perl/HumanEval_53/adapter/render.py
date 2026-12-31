def render(case, args, expected) -> str:
    x, y = args
    return "check(%d, %s, %s, %s)" % (
        case,
        L.bigint(int(x)),
        L.bigint(int(y)),
        L.bigint(int(expected)),
    )
