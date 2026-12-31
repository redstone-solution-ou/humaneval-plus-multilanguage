def render(case, args, expected) -> str:
    return "check(t, %s, %s, %s)" % (
        L.int(case),
        L.float(args[0]),
        L.float(expected),
    )
