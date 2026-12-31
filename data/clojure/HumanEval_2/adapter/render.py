def render(case, args, expected) -> str:
    return "(check {} {} {})".format(
        L.int(case), L.double(args[0]), L.double(expected)
    )
