def render(case, args, expected):
    n = args[0]
    return "check(t, %s, %s, %s)" % (L.int(case), L.int(int(n)), L.int(int(expected)))
