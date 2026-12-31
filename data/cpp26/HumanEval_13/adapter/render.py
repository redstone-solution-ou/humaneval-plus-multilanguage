def render(case, args, expected):
    a, b = args
    return f"test_check({case}, {L.int(a)}, {L.int(b)}, {L.int(expected)})"
