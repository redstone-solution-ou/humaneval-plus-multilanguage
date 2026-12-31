def render(case, args, expected) -> str:
    planet1, planet2 = args
    items = L.list([L.str(planet) for planet in expected])
    return f"check {case} {L.str(planet1)} {L.str(planet2)} {items}"
