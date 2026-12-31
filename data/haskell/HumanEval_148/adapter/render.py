def render(case, args, expected):
    planet1, planet2 = args
    items = ", ".join(L.str(x) for x in expected)
    return f"check {case} {L.str(planet1)} {L.str(planet2)} [{items}]"
