def render(case, args, expected):
    n, = args
    return f"test_check({case}, {L.int(n)}, {L.int(expected)})"
