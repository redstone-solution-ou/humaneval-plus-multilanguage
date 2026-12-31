def render(case, args, expected) -> str:
    n = args[0]
    return f"test_check({L.int(case)}, {L.int(n)}, {L.bool(expected)})"
