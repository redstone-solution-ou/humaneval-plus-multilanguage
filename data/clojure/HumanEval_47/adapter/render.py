def render(case, args, expected):
    xs = "[" + " ".join(L.double(float(x)) for x in args[0]) + "]"
    return "(check " + str(case) + " " + xs + " " + L.double(float(expected)) + ")"
