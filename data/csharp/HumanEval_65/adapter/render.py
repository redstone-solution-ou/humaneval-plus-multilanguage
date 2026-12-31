def render(case, args, expected):
    x, shift = args
    return f"Check({case}, {L.bigint(x)}, {L.bigint(shift)}, {L.str(expected)})"
