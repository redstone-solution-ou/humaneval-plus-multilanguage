def render(case, args, expected):
    parts = "[" + ", ".join(L.str(s) for s in args[0]) + "]"
    return f"check({case}, {parts}, {L.str(expected)})"
