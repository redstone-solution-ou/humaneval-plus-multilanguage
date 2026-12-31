def render(case, args, expected) -> str:
    n = args[0]
    return f"Test.Check({L.int(case)}, {L.long(n)}, {L.bool(expected)})"
