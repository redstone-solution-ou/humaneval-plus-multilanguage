def render(case, args, expected) -> str:
    items = ", ".join(L.str(item) for item in expected)
    return f"check(t, {L.int(case)}, {L.str(args[0])}, []string{{{items}}})"
