def render(case, args, expected):
    xs = ", ".join(L.int(v) for v in args[0])
    return f"check({case}, [{xs}], {L.float(expected)})"
