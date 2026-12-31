def render(case, args, expected) -> str:
    # The expected value can exceed 64 bits, so it is written as a decimal string.
    return "check({}, {}, {})".format(
        L.int(case), L.int(int(args[0])), L.str(str(int(expected)))
    )
