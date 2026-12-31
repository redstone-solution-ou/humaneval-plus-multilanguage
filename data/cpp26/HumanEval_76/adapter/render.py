def render(case, args, expected):
    x, n = args
    return f"test_check({case}, {L.int(x)}, {L.int(n)}, {L.bool(expected)})"
