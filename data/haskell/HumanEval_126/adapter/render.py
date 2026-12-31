def render(case, args, expected):
    xs = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return "check " + str(case) + " " + xs + " " + L.bool(expected)
