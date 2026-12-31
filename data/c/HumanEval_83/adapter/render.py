def render(case, args, expected):
    import sys
    # The expected values have more digits than the default limit of str(int).
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    return "test_check(%d, %s, %s)" % (case, L.int(args[0]), L.str(str(expected)))
