def render(case, args, expected):
    items = [L.str(s) for s in expected]
    return f"check({case}, {L.str(args[0])}, {L.vector('String', items)})"
