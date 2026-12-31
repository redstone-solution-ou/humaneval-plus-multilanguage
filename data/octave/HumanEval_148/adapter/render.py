def render(case, args, expected) -> str:
    planet1, planet2 = args
    return "check({}, {}, {}, {})".format(
        L.num(case),
        L.str(planet1),
        L.str(planet2),
        L.cell([L.str(name) for name in expected]),
    )
