def render(case, args, expected) -> str:
    x, shift = args
    return "(check {} {} {} {})".format(
        L.int(case), L.int(x), L.int(shift), L.str(expected)
    )
