def render(case, args, expected) -> str:
    x, n = args
    return "test_check(%s, %s, %s, %s)" % (
        L.int(case),
        L.str(x),
        L.str(n),
        L.bool(expected),
    )
