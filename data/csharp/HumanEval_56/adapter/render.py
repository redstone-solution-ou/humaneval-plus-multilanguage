def render(case, args, expected) -> str:
    return f"Test.Check({case}, {L.str(args[0])}, {L.bool(expected)})"
