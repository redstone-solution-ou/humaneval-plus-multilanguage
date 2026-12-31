def render(case, args, expected) -> str:
    s, n = args
    if len(expected) == 0:
        exp = "character(0)"
    else:
        exp = "c(" + ", ".join(L.str(w) for w in expected) + ")"
    return f"check({L.int(case)}, {L.str(s)}, {L.num(n)}, {exp})"
