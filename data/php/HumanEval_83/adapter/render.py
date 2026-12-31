def render(case, args, expected) -> str:
    import sys
    # The expected values can have more digits than the default limit of str(int).
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    return "test_check(%s, %s, %s)" % (
        L.int(case),
        L.int(args[0]),
        L.str(str(int(expected))),
    )
