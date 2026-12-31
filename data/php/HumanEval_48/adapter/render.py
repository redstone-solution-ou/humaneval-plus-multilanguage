def render(case, args, expected) -> str:
    text = args[0]
    return f"test_check({L.int(case)}, {L.str(text)}, {L.bool(expected)})"
