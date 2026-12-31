def render(case, args, expected):
    return f"test_check({case}, {L.str(args[0])}, {L.bool(expected)})"
