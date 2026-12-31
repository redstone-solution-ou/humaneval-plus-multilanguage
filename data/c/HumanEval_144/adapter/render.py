def render(case, args, expected):
    x, n = args
    return f"test_check({case}, {L.str(x)}, {L.str(n)}, {L.bool(expected)})"
