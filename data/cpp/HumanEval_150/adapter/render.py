def render(case, args, expected) -> str:
    n, x, y = args
    return f"test_check({case}, {L.int(n)}, {L.int(x)}, {L.int(y)}, {L.int(expected)})"
