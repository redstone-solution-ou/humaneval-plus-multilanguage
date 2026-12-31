def render(case, args, expected) -> str:
    string = L.str(args[0])
    if len(expected) == 0:
        items = "character(0)"
    else:
        items = "c(" + ", ".join(L.str(s) for s in expected) + ")"
    return "check(" + L.int(case) + ", " + string + ", " + items + ")"
