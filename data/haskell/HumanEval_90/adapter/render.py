def render(case, args, expected):
    xs = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    if expected is None:
        want = L.nothing()
    else:
        want = "(" + L.just(L.int(expected)) + ")"
    return "check " + str(case) + " " + xs + " " + want
