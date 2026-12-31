def render(case, args, expected):
    return f"Check({case}, {L.str(args[0])}, {L.bool(expected)})"
