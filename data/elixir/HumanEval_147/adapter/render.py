def render(case, args, expected) -> str:
    # The expected value can be a Python bool, which is the integer 0 or 1 here.
    return "check(%s, %s, %s)" % (
        L.int(int(case)),
        L.int(int(args[0])),
        L.int(int(expected)),
    )
