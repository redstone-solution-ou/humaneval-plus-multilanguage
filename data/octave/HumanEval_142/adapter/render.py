def render(case, args, expected):
    lst = L.row([L.num(x) for x in args[0]])
    return f"check({L.num(case)}, {lst}, {L.num(expected)})"
