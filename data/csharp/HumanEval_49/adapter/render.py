def render(case, args, expected) -> str:
    n, p = args
    return f"Test.Check({L.int(case)}, {L.long(n)}, {L.long(p)}, {L.long(expected)})"
