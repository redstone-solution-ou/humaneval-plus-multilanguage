def render(case, args, expected) -> str:
    return f"Test.Check({L.int(case)}, {L.long(args[0])}, {L.long(expected)})"
