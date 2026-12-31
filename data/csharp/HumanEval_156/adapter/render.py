def render(case, args, expected):
    return f"Test.Check({L.int(case)}, {L.long(args[0])}, {L.str(expected)})"
