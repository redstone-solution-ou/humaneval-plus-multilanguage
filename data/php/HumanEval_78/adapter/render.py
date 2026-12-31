def render(case, args, expected) -> str:
    return "test_check({}, {}, {})".format(
        L.int(case), L.str(args[0]), L.int(expected)
    )
