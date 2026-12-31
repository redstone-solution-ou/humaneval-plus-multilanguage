def render(case, args, expected) -> str:
    a, b = args
    return f"Test.Check({case}, {L.str(a)}, {L.str(b)}, {L.str(expected)})"
