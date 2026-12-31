def render(case, args, expected):
    # int() only normalizes a Python bool to the integer 0 or 1.
    return f"test_check({case}, {L.int(int(args[0]))}, {L.int(int(expected))})"
