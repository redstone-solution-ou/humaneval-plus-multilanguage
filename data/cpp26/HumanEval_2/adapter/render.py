def render(case, args, expected):
    return f"test_check({case}, {L.double(args[0])}, {L.double(expected)})"
