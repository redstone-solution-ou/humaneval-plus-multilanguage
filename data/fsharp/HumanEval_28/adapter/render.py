def render(case, args, expected) -> str:
    strings = L.list([L.str(s) for s in args[0]])
    return f"check {case} {strings} {L.str(expected)}"
