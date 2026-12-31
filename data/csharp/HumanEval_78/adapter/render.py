def render(case, args, expected) -> str:
    num, = args
    return f"Check({L.int(case)}, {L.str(num)}, {L.long(expected)})"
