def render(case, args, expected) -> str:
    return "check(%s, %s, %s)" % (
        L.int(case),
        L.double(args[0]),
        L.double(expected),
    )
