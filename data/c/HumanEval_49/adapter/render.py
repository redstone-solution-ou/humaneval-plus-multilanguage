def render(case, args, expected) -> str:
    n, p = args
    return f"test_check({case}, {L.int(n)}, {L.int(p)}, {L.int(expected)})"
