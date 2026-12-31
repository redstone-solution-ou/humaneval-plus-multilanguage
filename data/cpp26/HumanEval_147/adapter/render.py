def render(case, args, expected) -> str:
    n = args[0]
    return f"test_check({case}, {L.int(int(n))}, {L.int(int(expected))})"
