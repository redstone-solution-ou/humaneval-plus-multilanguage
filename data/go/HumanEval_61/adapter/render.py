def render(case, args, expected) -> str:
    return "check(t, %s, %s, %s)" % (
        L.int(case),
        L.str(args[0]),
        L.bool(expected),
    )
