def render(case, args, expected):
    string, substring = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.str(string),
        L.str(substring),
        L.long(expected),
    )
