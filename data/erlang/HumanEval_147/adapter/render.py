def render(case, args, expected):
    # A bool of Python is the integer 0 or 1 here.
    return "check({}, {}, {})".format(
        L.int(case), L.int(int(args[0])), L.int(int(expected))
    )
