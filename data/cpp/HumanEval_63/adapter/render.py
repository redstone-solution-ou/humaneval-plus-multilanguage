def render(case, args, expected) -> str:
    n = L.int(int(args[0]))
    # The expected value can exceed 64 bits, so it is written as a decimal string.
    want = L.str(str(int(expected)))
    return f"test_check({case}, {n}, {want})"
