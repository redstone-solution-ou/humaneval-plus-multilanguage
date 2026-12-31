def render(case, args, expected):
    x, shift = args
    return f"check({L.int(case)}, {L.num(x)}, {L.num(shift)}, {L.str(expected)})"
