def render(case, args, expected):
    numbers = L.row([L.float(x) for x in args[0]])
    return f"check({L.num(case)}, {numbers}, {L.float(expected)})"
