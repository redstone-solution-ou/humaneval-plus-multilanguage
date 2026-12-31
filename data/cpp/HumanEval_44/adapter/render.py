def render(case, args, expected) -> str:
    x, base = args
    return f"test_check({case}, {L.int(x)}, {L.int(base)}, {L.str(expected)})"
