def render(case, args, expected):
    return "check " + str(case) + " (" + L.int(args[0]) + ") " + L.str(expected)
