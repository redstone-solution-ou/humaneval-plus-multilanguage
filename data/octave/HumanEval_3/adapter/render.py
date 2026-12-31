def render(case, args, expected) -> str:
    operations = L.row([L.num(x) for x in args[0]])
    return f"check({case}, {operations}, {L.bool(expected)})"
