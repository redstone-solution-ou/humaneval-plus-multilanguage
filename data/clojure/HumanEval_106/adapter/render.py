def render(case, args, expected) -> str:
    items = " ".join(L.int(x) for x in expected)
    return "(check " + str(case) + " " + L.int(args[0]) + " [" + items + "])"
