def render(case, args, expected):
    return f"check(t, {case}, {L.str(args[0])}, {L.bool(expected)})"
