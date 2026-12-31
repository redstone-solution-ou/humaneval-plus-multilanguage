def render(case, args, expected) -> str:
    x, y = args
    return f"Test.Check({L.int(case)}, {L.long(x)}, {L.long(y)}, {L.long(expected)})"
