def render(case, args, expected) -> str:
    x, y = args
    return f"test_check({case}, {L.int(x)}, {L.int(y)}, {L.int(expected)})"
