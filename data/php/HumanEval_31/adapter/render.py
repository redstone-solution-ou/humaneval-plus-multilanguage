def render(case, args, expected) -> str:
    return f"test_check({L.int(case)}, {L.int(args[0])}, {L.bool(expected)})"
