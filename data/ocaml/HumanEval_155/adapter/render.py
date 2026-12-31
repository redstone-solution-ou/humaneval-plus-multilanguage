def render(case, args, expected):
    num = "(" + L.int(args[0]) + ")"
    result = "(" + ", ".join(L.int(x) for x in expected) + ")"
    return "check " + str(case) + " " + num + " " + result
