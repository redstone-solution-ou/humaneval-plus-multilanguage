def render(case, args, expected) -> str:
    return "test_check(%s, %s, %s)" % (
        L.int(case),
        L.float(args[0]),
        L.float(expected),
    )
