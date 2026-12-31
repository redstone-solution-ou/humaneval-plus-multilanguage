def render(case, args, expected) -> str:
    import sys

    # The expected values have more digits than the default limit of str(int).
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    n = args[0]
    return "test_check(%s, %s, %s)" % (
        L.int(case),
        L.int(n),
        L.str(str(int(expected))),
    )
