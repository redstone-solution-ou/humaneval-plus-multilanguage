def render(case, args, expected):
    return f"test_check({case}, {L.int(args[0])}, {L.int(int(expected))})"
