def render(case, args, expected):
    planet1, planet2 = args
    if len(expected) == 0:
        want = "character(0)"
    else:
        want = "c(" + ", ".join(L.str(p) for p in expected) + ")"
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.str(planet1),
        L.str(planet2),
        want,
    )
