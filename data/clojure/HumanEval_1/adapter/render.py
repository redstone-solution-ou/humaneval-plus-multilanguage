def render(case, args, expected) -> str:
    items = " ".join(L.str(s) for s in expected)
    return "(check " + str(case) + " " + L.str(args[0]) + " [" + items + "])"
