def render(case, args, expected):
    return f"check({L.int(case)}, {L.num(args[0])}, {L.bool(expected)})"
