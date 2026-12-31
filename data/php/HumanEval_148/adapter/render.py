def render(case, args, expected) -> str:
    planet1, planet2 = args
    items = ", ".join(L.str(name) for name in expected)
    return f"test_check({L.int(case)}, {L.str(planet1)}, {L.str(planet2)}, [{items}])"
