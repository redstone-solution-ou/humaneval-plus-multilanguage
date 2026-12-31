def render(case, args, expected) -> str:
    s, n = args
    return f"test_check({L.int(case)}, {L.str(s)}, {L.int(n)}, {L.int(expected)})"
