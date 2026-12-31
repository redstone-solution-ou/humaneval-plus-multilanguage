def render(case, args, expected) -> str:
    words = "[]string{" + ", ".join(L.str(w) for w in args[0]) + "}"
    return f"check(t, {L.int(case)}, {words}, {L.str(expected)})"
