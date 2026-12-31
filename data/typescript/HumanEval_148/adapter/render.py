def render(case, args, expected) -> str:
    planet1, planet2 = args
    items = ", ".join(L.str(item) for item in expected)
    return f"check({L.int(case)}, {L.str(planet1)}, {L.str(planet2)}, [{items}])"
