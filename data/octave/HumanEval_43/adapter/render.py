def render(case, args, expected) -> str:
    v = L.row([L.num(int(x)) for x in args[0]])
    return f"check({case}, {v}, {L.bool(expected)})"
