def render(case, args, expected):
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.bigint(args[0]),
        L.long(expected[0]),
        L.long(expected[1]),
    )
