def render(case, args, expected):
    s, c = args
    text, flag = expected
    return "check %d %s %s (%s, %s)" % (
        case,
        L.str(s),
        L.str(c),
        L.str(text),
        L.bool(flag),
    )
