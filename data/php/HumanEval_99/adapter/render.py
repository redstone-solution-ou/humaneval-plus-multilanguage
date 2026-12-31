def render(case, args, expected) -> str:
    return "test_check(%s, %s, %s)" % (
        L.int(case),
        L.str(args[0]),
        L.str(str(expected)),
    )
