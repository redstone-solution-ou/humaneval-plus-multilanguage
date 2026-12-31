def render(case, args, expected) -> str:
    string, substring = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.str(string),
        L.str(substring),
        L.num(expected),
    )
