def render(case, args, expected) -> str:
    lst = L.row([L.float(x) for x in args[0]])
    return f"check({L.num(case)}, {lst}, {L.num(expected)})"
