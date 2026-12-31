def render(case, args, expected) -> str:
    return f"test_check({case}, {L.str(args[0])}, {L.bool(expected)})"
