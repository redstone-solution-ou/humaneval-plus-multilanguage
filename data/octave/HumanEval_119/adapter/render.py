def render(case, args, expected) -> str:
    lst = L.cell([L.str(s) for s in args[0]])
    return f"check({L.num(case)}, {lst}, {L.str(expected)})"
