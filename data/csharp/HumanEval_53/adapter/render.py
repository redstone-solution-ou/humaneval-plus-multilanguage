def render(case, args, expected) -> str:
    x, y = args
    return "Check(%d, %s, %s, %s)" % (
        case,
        L.bigint(int(x)),
        L.bigint(int(y)),
        L.bigint(int(expected)),
    )
