def render(case, args, expected):
    string, substring = args
    return f"test_check({case}, {L.str(string)}, {L.str(substring)}, {L.int(expected)})"
