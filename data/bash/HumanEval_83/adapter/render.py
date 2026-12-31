def render(case, args, expected) -> str:
    import sys
    # The expected values have more digits than the default limit of str(int).
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    return f"check {case} {L.str(str(expected))} {L.int(args[0])}"
