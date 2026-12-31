def render(case, args, expected) -> str:
    s = args[0]
    return f"test_check({L.int(case)}, {L.str(s)}, {L.str(expected)})"
