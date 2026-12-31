def render(case, args, expected):
    planet1, planet2 = args
    return "check {} {} {} {}".format(
        L.int(case),
        L.str(planet1),
        L.str(planet2),
        "[" + "; ".join(L.str(p) for p in expected) + "]",
    )
