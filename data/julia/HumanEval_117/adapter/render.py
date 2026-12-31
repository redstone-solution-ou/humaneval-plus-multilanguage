def render(case, args, expected):
    s, n = args
    items = [L.str(word) for word in expected]
    return "check(%d, %s, %s, %s)" % (
        case,
        L.str(s),
        L.int(n),
        L.vector("String", items),
    )
