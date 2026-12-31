def render(case, args, expected) -> str:
    strings = "[" + ", ".join(L.str(s) for s in args[0]) + "]"
    return f"Check({case}, {strings}, {L.str(expected)})"
