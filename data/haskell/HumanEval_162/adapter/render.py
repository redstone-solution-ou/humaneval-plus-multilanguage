def render(case, args, expected):
    text = args[0]
    if expected is None:
        want = L.nothing()
    else:
        want = L.just(L.str(expected))
    return "check " + str(case) + " (" + L.str(text) + ") (" + want + ")"
