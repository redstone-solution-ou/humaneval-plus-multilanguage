def render(case, args, expected) -> str:
    strings = "List.<String>of(" + ", ".join(L.str(s) for s in args[0]) + ")"
    return f"check({case}, {strings}, {L.str(expected)})"
