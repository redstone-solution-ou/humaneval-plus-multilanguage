def render(case, args, expected) -> str:
    return "check(%s, %s, %s)" % (
        L.num(case),
        L.num(args[0]),
        L.str(str(expected)),
    )
