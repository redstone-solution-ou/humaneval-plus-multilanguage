def render(case, args, expected) -> str:
    # The integers may exceed 64 bits, so they are written as decimal strings.
    return "check {} {} {}".format(
        L.int(case), L.str(str(args[0])), L.str(str(expected))
    )
