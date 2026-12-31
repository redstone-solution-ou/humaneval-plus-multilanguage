def render(case, args, expected) -> str:
    return "check(%s, %s, %s)" % (
        L.num(case),
        L.str(args[0]),
        L.bool(expected),
    )
