def render(case, args, expected):
    return f"check({case}, {L.int(args[0])}, {L.bigint(expected)})"
