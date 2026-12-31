def render(case, args, expected):
    n = L.int64(args[0])
    if args[0] < 0:
        n = "(" + n + ")"
    return "check " + str(case) + " " + n + " " + L.bool(expected)
