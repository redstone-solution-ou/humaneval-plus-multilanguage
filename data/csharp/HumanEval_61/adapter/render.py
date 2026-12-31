def render(case, args, expected) -> str:
    return f"Test.Check({L.int(case)}, {L.str(args[0])}, {L.bool(expected)})"
