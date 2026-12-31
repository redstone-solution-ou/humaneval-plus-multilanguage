def render(case, args, expected):
    # The argument can exceed 64 bits, so it is written as its decimal text.
    decimal = L.cstr(str(int(args[0])))
    return f"test_check({case}, {decimal}, {L.str(expected)})"
