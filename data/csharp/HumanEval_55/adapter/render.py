def render(case, args, expected) -> str:
    return f"Check({case}, {L.long(int(args[0]))}, {L.long(int(expected))})"
