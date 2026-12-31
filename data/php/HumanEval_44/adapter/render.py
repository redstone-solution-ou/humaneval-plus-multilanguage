def render(case, args, expected) -> str:
    x, base = args
    return f"test_check({L.int(case)}, {L.int(x)}, {L.int(base)}, {L.str(expected)})"
