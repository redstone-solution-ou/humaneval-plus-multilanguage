def render(case, args, expected) -> str:
    strings = "List(" + ", ".join(L.str(s) for s in args[0]) + ")"
    return f"check({L.int(case)}, {strings}, {L.str(expected)})"
