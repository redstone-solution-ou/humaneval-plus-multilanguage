def render(case, args, expected) -> str:
    return f"check({L.int(case)}, {L.int(int(args[0]))}, {L.bigint(int(expected))})"
