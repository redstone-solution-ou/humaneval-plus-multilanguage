def render(case, args, expected) -> str:
    x, y = args
    return "check %d (%s) (%s) (%s)" % (
        case,
        L.int(int(x)),
        L.int(int(y)),
        L.int(int(expected)),
    )
