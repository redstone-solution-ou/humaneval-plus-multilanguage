def render(case, args, expected) -> str:
    a, b = args
    return f"test_check({case}, {L.str(a)}, {L.str(b)}, {L.bool(expected)})"
