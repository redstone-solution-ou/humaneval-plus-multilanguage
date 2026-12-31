def render(case, args, expected) -> str:
    s = args[0]
    words = ", ".join(L.str(w) for w in expected)
    return f"check(t, {case}, {L.str(s)}, []string{{{words}}})"
