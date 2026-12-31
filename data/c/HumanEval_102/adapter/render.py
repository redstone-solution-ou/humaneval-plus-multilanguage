def render(case, args, expected):
    x, y = args
    return f"test_check({case}, {L.int(x)}, {L.int(y)}, {L.int(expected)})"
