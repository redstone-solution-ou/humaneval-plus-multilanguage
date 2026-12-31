def render(case, args, expected):
    return "check(t, %s, %s, %s)" % (
        L.int(case),
        L.str(args[0]),
        L.str(str(expected)),
    )
