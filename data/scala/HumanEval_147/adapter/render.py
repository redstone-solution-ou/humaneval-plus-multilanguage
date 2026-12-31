def render(case, args, expected):
    return f"check({L.int(case)}, {L.long(int(args[0]))}, {L.long(int(expected))})"
