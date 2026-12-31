def render(case, args, expected) -> str:
    return "test_check(%s, %s, %s)" % (
        L.int(case),
        L.int(args[0]),
        L.bool(expected),
    )
