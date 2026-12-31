def render(case, args, expected) -> str:
    arr = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    return "(check " + L.int(case) + " " + arr + " " + L.bool(expected) + ")"
