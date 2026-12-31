def render(case, args, expected):
    # The argument can exceed 64 bits, so it is written as decimal text.
    return "test_check(%d, %s, %s)" % (case, L.str(str(int(args[0]))), L.str(expected))
