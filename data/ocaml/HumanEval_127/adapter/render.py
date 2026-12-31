def render(case, args, expected):
    def pair(p):
        return "(" + ", ".join(L.int(x) for x in p) + ")"
    return "check " + str(case) + " " + pair(args[0]) + " " + pair(args[1]) + " " + L.str(expected)
