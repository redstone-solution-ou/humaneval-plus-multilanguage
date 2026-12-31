def render(case, args, expected):
    text = L.str(args[0])
    exp = L.nil() if expected is None else L.str(expected)
    return "(check " + L.int(case) + " " + text + " " + exp + ")"
