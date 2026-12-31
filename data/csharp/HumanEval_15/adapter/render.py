def render(case, args, expected):
    return f"Test.Check({case}, {L.long(args[0])}, {L.str(expected)})"
