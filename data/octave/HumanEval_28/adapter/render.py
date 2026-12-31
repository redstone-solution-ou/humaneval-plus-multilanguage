def render(case, args, expected) -> str:
    strings = L.cell([L.str(s) for s in args[0]])
    return f"check({L.num(case)}, {strings}, {L.str(expected)})"
