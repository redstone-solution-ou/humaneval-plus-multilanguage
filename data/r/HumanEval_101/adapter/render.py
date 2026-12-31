def render(case, args, expected) -> str:
    if expected:
        words = "c(" + ", ".join(L.str(w) for w in expected) + ")"
    else:
        words = "character(0)"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + words + ")"
