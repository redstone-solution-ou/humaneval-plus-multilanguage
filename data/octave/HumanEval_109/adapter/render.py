def render(case, args, expected) -> str:
    arr = L.row([L.num(x) for x in args[0]])
    return f"check({L.num(case)}, {arr}, {L.bool(expected)})"
