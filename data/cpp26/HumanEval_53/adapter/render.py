def render(case, args, expected) -> str:
    x, y = args
    # int() only turns a Python bool into the equal integer 0 or 1.
    return f"test_check({case}, {L.int(int(x))}, {L.int(int(y))}, {L.int(int(expected))})"
