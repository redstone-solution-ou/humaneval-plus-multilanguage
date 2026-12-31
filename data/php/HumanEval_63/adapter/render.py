def render(case, args, expected) -> str:
    # The expected value can exceed 64 bits: it is written as a decimal string.
    return "test_check({}, {}, {})".format(
        L.int(case),
        L.int(int(args[0])),
        L.str(str(int(expected))),
    )
