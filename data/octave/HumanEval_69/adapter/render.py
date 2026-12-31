def render(case, args, expected) -> str:
    lst = L.row([L.num(x) for x in args[0]])
    return f"check({case}, {lst}, {L.num(expected)})"
