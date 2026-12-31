def render(case, args, expected) -> str:
    (s,) = args
    return f"test_check({case}, {L.str(s)}, {L.int(expected)})"
