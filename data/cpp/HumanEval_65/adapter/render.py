def render(case, args, expected) -> str:
    x, shift = args
    return f"test_check({case}, {L.int(x)}, {L.int(shift)}, {L.str(expected)})"
