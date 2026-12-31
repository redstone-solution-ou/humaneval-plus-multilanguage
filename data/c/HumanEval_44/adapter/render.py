def render(case, args, expected):
    x, base = args
    return f"test_check({case}, {L.int(x)}, {L.int(base)}, {L.str(expected)})"
