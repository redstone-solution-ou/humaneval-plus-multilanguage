def render(case, args, expected):
    sides = ", ".join(L.float(float(v)) for v in args)
    return f"check({case}, {sides}, {L.bool(expected)})"
