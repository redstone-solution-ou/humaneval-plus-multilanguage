def render(case, args, expected):
    return f"check({L.int(case)}, {L.str(args[0])}, {L.long(expected)})"
