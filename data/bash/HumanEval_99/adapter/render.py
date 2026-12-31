def render(case, args, expected) -> str:
    # The result can exceed 64 bits, so it is written as a word of its digits.
    return "check {} {} {}".format(
        L.int(case), L.str(args[0]), L.str(str(expected))
    )
