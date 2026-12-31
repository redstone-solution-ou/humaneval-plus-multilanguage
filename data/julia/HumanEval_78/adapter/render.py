def render(case, args, expected):
    num = args[0]
    return f"check({case}, {L.str(num)}, {L.int(expected)})"
