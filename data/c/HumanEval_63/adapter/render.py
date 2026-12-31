def render(case, args, expected) -> str:
    # The expected value can exceed 64 bits, and C has no 128-bit literals,
    # so it is written as a decimal string.
    n = L.int(int(args[0]))
    want = L.str(str(int(expected)))
    return f"test_check({case}, {n}, {want})"
