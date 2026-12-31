def render(case, args, expected) -> str:
    s, chars = args
    text, flag = expected
    return "check(%s, %s, %s, list(%s, %s))" % (
        L.int(case),
        L.str(s),
        L.str(chars),
        L.str(text),
        L.bool(flag),
    )
