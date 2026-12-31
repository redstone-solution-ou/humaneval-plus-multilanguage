def render(case, args, expected):
    a = args[0]
    return "check(t, " + ", ".join([L.int(case), L.int(a), L.bool(expected)]) + ")"
