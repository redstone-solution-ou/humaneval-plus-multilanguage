def render(case, args, expected) -> str:
    # int() only writes a Python bool as the integer 0 or 1.
    return "test_check(%s, %s, %s)" % (
        L.int(case),
        L.int(int(args[0])),
        L.int(int(expected)),
    )
