def render(case, args, expected):
    values = " ".join("(" + L.float(v) + ")" for v in list(args) + [expected])
    return "check " + str(case) + " " + values
