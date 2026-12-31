def render(case, args, expected) -> str:
    text, substring = args
    return f"Test.Check({L.int(case)}, {L.str(text)}, {L.str(substring)}, {L.long(expected)})"
