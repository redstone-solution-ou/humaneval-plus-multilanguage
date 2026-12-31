def render(case, args, expected) -> str:
    s, n = args
    return f"Test.Check({case}, {L.str(s)}, {L.long(n)}, {L.long(expected)})"
