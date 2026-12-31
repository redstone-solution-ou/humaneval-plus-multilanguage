def render(case, args, expected):
    lst = L.list([L.str(s) for s in args[0]])
    exp = L.list([L.str(s) for s in expected])
    return "check " + L.int(case) + " " + lst + " " + exp
