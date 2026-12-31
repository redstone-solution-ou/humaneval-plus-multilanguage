def render(case, args, expected) -> str:
    return f"test_check({case}, {L.str(args[0])}, {L.int(expected)})"
