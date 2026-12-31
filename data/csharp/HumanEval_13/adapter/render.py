def render(case, args, expected) -> str:
    a, b = args
    return f"Test.Check({L.int(case)}, {L.long(a)}, {L.long(b)}, {L.long(expected)})"
