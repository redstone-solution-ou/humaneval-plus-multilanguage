def render(case, args, expected) -> str:
    x, to_base = args
    return f"Test.Check({L.int(case)}, {L.long(x)}, {L.long(to_base)}, {L.str(expected)})"
