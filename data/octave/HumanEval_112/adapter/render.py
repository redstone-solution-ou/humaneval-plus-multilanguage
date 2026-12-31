def render(case, args, expected) -> str:
    s, c = args
    text, flag = expected
    return "check(%s, %s, %s, %s, %s)" % (
        L.num(case),
        L.str(s),
        L.str(c),
        L.str(text),
        L.bool(flag),
    )
