def render(case, args, expected) -> str:
    strs = "[]string{" + ", ".join(L.str(s) for s in args[0]) + "}"
    return f"check(t, {case}, {strs}, {L.str(expected)})"
