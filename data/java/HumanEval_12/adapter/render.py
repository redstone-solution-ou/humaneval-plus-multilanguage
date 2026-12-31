def render(case, args, expected) -> str:
    strings = "List.of(" + ", ".join(L.str(s) for s in args[0]) + ")"
    if expected is None:
        result = "Optional.empty()"
    else:
        result = "Optional.of(" + L.str(expected) + ")"
    return "check(" + L.int(case) + ", " + strings + ", " + result + ")"
