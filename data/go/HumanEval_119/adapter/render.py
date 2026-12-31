def render(case, args, expected) -> str:
    lst = "[]string{" + ", ".join(L.str(s) for s in args[0]) + "}"
    return f"check(t, {L.int(case)}, {lst}, {L.str(expected)})"
