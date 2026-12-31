def render(case, args, expected):
    n, m = args
    if isinstance(expected, str):
        exp = "(Right " + L.str(expected) + ")"
    else:
        exp = "(Left (" + L.int(expected) + "))"
    return "check " + str(case) + " (" + L.int(n) + ") (" + L.int(m) + ") " + exp
