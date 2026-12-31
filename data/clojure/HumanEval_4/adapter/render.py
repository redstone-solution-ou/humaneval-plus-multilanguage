def render(case, args, expected) -> str:
    numbers = "[" + " ".join(L.double(x) for x in args[0]) + "]"
    return "(check " + str(case) + " " + numbers + " " + L.double(expected) + ")"
