def render(case, args, expected) -> str:
    return f"check({L.int(case)}, {L.long(int(args[0]))}, {L.long(int(expected))})"
