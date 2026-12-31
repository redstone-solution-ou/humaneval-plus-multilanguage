def render(case, args, expected):
    n = args[0]
    return f"check({L.int(case)}, {L.long(int(n))}, {L.long(int(expected))})"
